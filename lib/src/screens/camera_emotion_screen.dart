import 'dart:typed_data';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';

import '../services/emotion_heuristic.dart';
import '../state/game_controller.dart';
//import '../state/reports_controller.dart';
import '../models/difficulty.dart';
/*
class CameraEmotionScreen extends StatefulWidget {
  const CameraEmotionScreen({super.key});

  @override
  State<CameraEmotionScreen> createState() => _CameraEmotionScreenState();
}

class _CameraEmotionScreenState extends State<CameraEmotionScreen> {
  CameraController? _cam;
  FaceDetector? _detector;

  bool _busy = false;
  String _status = "تهيئة...";
  String _emotionLabel = "—";
  double _conf = 0;
  int _faces = 0;

  DateTime _last = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void dispose() {
    _cam?.dispose();
    _detector?.close();
    super.dispose();
  }

  Future<void> _init() async {
    setState(() => _status = "طلب صلاحية الكاميرا...");

    final perm = await Permission.camera.request();
    if (!perm.isGranted) {
      setState(() => _status = "تم رفض صلاحية الكاميرا");
      return;
    }

    final cams = await availableCameras();
    final front = cams.where((c) => c.lensDirection == CameraLensDirection.front).toList();
    final desc = front.isNotEmpty ? front.first : cams.first;

    final controller = CameraController(
      desc,
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.yuv420,
    );

    await controller.initialize();

    _detector = FaceDetector(
      options: FaceDetectorOptions(
        enableClassification: true, // smile/eyes probabilities
        enableTracking: true,
        performanceMode: FaceDetectorMode.fast,
      ),
    );

    await controller.startImageStream(_onFrame);

    setState(() {
      _cam = controller;
      _status = "شغّال ✅";
    });
  }

  // Attention score based on head pose: closer to 1 means facing camera
  double _attentionFromHeadPose(Face f) {
    final yaw = (f.headEulerAngleY ?? 0).abs();
    final pitch = (f.headEulerAngleX ?? 0).abs();

    final aYaw = (1 - (yaw / 30)).clamp(0.0, 1.0);
    final aPitch = (1 - (pitch / 25)).clamp(0.0, 1.0);

    return ((aYaw + aPitch) / 2).clamp(0.0, 1.0);
  }

  Future<void> _onFrame(CameraImage img) async {
    if (!mounted || _busy || _detector == null || _cam == null) return;

    // Throttle to reduce load
    final now = DateTime.now();
    if (now.difference(_last).inMilliseconds < 180) return;
    _last = now;

    _busy = true;
    try {
      final input = _toInputImage(img, _cam!.description.sensorOrientation);
      final faces = await _detector!.processImage(input);

      String label = "—";
      double conf = 0;

      if (faces.isNotEmpty) {
        // pick the largest face
        faces.sort((a, b) => b.boundingBox.size.area.compareTo(a.boundingBox.size.area));
        final f = faces.first;

        final attention = _attentionFromHeadPose(f);

        final emo = EmotionHeuristic.classify(
          smiling: f.smilingProbability,
          leftEyeOpen: f.leftEyeOpenProbability,
          rightEyeOpen: f.rightEyeOpenProbability,
          attention: attention,
        );

        label = emo.label;
        conf = emo.confidence;

        // ✅ 핵: update game difficulty based on emotion label
        await context.read<GameController>().applyEmotion(label);

        // update reports stats view model
        await context.read<ReportsController>().refresh();
      }

      if (!mounted) return;
      setState(() {
        _faces = faces.length;
        _emotionLabel = label;
        _conf = conf;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() => _status = "خطأ: $e");
    } finally {
      _busy = false;
    }
  }

  // ✅ FIXED: No planeData / InputImagePlaneMetadata (compatible with google_mlkit_face_detection ^0.12.0)
  InputImage _toInputImage(CameraImage image, int rotationDegrees) {
    final bytes = _concatPlanes(image.planes);
    final size = Size(image.width.toDouble(), image.height.toDouble());

    final rotation = switch (rotationDegrees) {
      90 => InputImageRotation.rotation90deg,
      180 => InputImageRotation.rotation180deg,
      270 => InputImageRotation.rotation270deg,
      _ => InputImageRotation.rotation0deg,
    };

    // MLKit expects a valid format; fallback to NV21 on Android
    final format =
        InputImageFormatValue.fromRawValue(image.format.raw) ?? InputImageFormat.nv21;

    final bytesPerRow = image.planes.isNotEmpty ? image.planes.first.bytesPerRow : image.width;

    final meta = InputImageMetadata(
      size: size,
      rotation: rotation,
      format: format,
      bytesPerRow: bytesPerRow,
    );

    return InputImage.fromBytes(bytes: bytes, metadata: meta);
  }
  Uint8List _concatPlanes(List<Plane> planes) {
    final builder = BytesBuilder(copy: false);
    for (final p in planes) {
      builder.add(p.bytes);
    }
    return builder.toBytes();
  }
  // Uint8List _concatPlanes(List<Plane> planes) {
  //   final write = WriteBuffer();
  //   for (final p in planes) {
  //     write.putUint8List(p.bytes);
  //   }
  //   return write.done().buffer.asUint8List();
  // }

  @override
  Widget build(BuildContext context) {
    final diff = context.watch<GameController>().difficulty;

    return Scaffold(
      appBar: AppBar(title: const Text("تحليل المشاعر (Google ML Kit)")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (_cam == null)
              Expanded(child: Center(child: Text(_status)))
            else
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: CameraPreview(_cam!),
                ),
              ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("الوجوه المكتشفة"),
                          const SizedBox(height: 6),
                          Text("$_faces", style: Theme.of(context).textTheme.headlineSmall),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("الانفعال (تقريبي)"),
                          const SizedBox(height: 6),
                          Text(_emotionLabel, style: Theme.of(context).textTheme.headlineSmall),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Expanded(child: Text("Confidence: ${(100 * _conf).toStringAsFixed(0)}%")),
                    const SizedBox(width: 10),
                    Chip(label: Text("صعوبة اللعبة الآن: ${diff.label}")),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 6),
            const Text("ملاحظة: المشاعر هنا استنتاج تقريبي من smile/eyes/headPose."),
          ],
        ),
      ),
    );
  }
}

extension _AreaX on Size {
  double get area => width * height;
}
*/