import 'dart:async';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class EmotionCaptureScreen extends StatefulWidget {
  const EmotionCaptureScreen({super.key});

  @override
  State<EmotionCaptureScreen> createState() => _EmotionCaptureScreenState();
}

class _EmotionCaptureScreenState extends State<EmotionCaptureScreen> {
  CameraController? _controller;
  bool _busy = false;
  bool _ready = false;

  late final FaceDetector _detector;

  @override
  void initState() {
    super.initState();

    _detector = FaceDetector(
      options: FaceDetectorOptions(
        enableClassification: true, // ✅ لازم للـ smile/eyes probabilities
        enableTracking: true,
        performanceMode: FaceDetectorMode.fast,
      ),
    );

    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cams = await availableCameras();
      final front = cams.firstWhere(
            (c) => c.lensDirection == CameraLensDirection.front,
        orElse: () => cams.first,
      );

      final c = CameraController(
        front,
        ResolutionPreset.medium,
        enableAudio: false,
        imageFormatGroup: ImageFormatGroup.yuv420,
      );

      await c.initialize();
      if (!mounted) return;

      setState(() {
        _controller = c;
        _ready = true;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Camera init error: $e")),
      );
      Navigator.pop(context, 4); // default "surprised"
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    _detector.close();
    super.dispose();
  }

  // ---------------------------
  // Capture one frame and analyze
  // ---------------------------
  Future<void> _captureAndDetect() async {
    if (_busy) return;
    setState(() => _busy = true);

    try {
      final c = _controller;
      if (c == null || !c.value.isInitialized) return;

      // Take a still image (easier than live stream and no metadata headaches)
      final file = await c.takePicture();
      final input = InputImage.fromFilePath(file.path);

      final faces = await _detector.processImage(input);

      if (faces.isEmpty) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("لم يتم اكتشاف وجه - حاول مرة أخرى")),
        );
        setState(() => _busy = false);
        return;
      }

      final f = faces.first;

      final smile = f.smilingProbability ?? 0.0;
      final le = f.leftEyeOpenProbability ?? 0.5;
      final re = f.rightEyeOpenProbability ?? 0.5;

      final code = _mapToEmotionCode(smile: smile, leftEye: le, rightEye: re);

      if (!mounted) return;
      Navigator.pop(context, code);
    } catch (e) {
      if (!mounted) return;
      Navigator.pop(context, 4);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  int _mapToEmotionCode({
    required double smile,
    required double leftEye,
    required double rightEye,
  }) {
    final eyeAvg = (leftEye + rightEye) / 2.0;

    // 1) Happy
    if (smile >= 0.60) return 1;

    // 2) Sad (low smile + sleepy eyes)
    if (smile <= 0.15 && eyeAvg <= 0.35) return 2;

    // 4) Surprised (very open eyes, not much smile)
    if (eyeAvg >= 0.75 && smile <= 0.40) return 4;

    // 3) Bored (neutral face)
    return 3;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("تحليل المشاعر"),
        ),
        body: !_ready
            ? const Center(child: CircularProgressIndicator())
            : Stack(
          children: [
            Positioned.fill(child: CameraPreview(_controller!)),
            Positioned(
              left: 16,
              right: 16,
              bottom: 20,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.55),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      "بعد الإجابة اضغطي زر الالتقاط لتحليل تعبير الوجه.\n"
                          "1 سعيد - 2 حزين - 3 ملل - 4 متفاجئ",
                      style: TextStyle(color: Colors.white, height: 1.3),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _busy ? null : _captureAndDetect,
                      icon: const Icon(Icons.camera_alt),
                      label: Text(_busy ? "..." : "التقاط وتحليل"),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextButton(
                    onPressed: _busy ? null : () => Navigator.pop(context, 4),
                    child: const Text("تخطي (افتراضي: متفاجئ)"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}