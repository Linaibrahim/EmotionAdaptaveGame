import 'package:camera/camera.dart';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

import 'emotion_heuristic.dart';

class EmotionCameraService {
  final FaceDetector _detector = FaceDetector(
    options: FaceDetectorOptions(
      enableClassification: true,
      enableTracking: true,
      performanceMode: FaceDetectorMode.fast,
    ),
  );

  Future<int?> captureAndAnalyzeCode() async {
    final cams = await availableCameras();
    final front = cams.where((c) => c.lensDirection == CameraLensDirection.front).toList();
    final desc = front.isNotEmpty ? front.first : cams.first;

    final cam = CameraController(desc, ResolutionPreset.medium, enableAudio: false);
    await cam.initialize();

    try {
      final file = await cam.takePicture();
      final input = InputImage.fromFilePath(file.path);
      final faces = await _detector.processImage(input);
      if (faces.isEmpty) return null;

      faces.sort((a, b) =>
          (b.boundingBox.width * b.boundingBox.height).compareTo(a.boundingBox.width * a.boundingBox.height));
      final f = faces.first;

      final attention = _attentionFromHeadPose(f);

      return EmotionHeuristic.classify(
        smiling: f.smilingProbability,
        leftEyeOpen: f.leftEyeOpenProbability,
        rightEyeOpen: f.rightEyeOpenProbability,
        attention: attention,
      );
    } finally {
      await cam.dispose();
      await _detector.close();
    }
  }

  double _attentionFromHeadPose(Face f) {
    final yaw = (f.headEulerAngleY ?? 0).abs();
    final pitch = (f.headEulerAngleX ?? 0).abs();
    final aYaw = (1 - (yaw / 30)).clamp(0.0, 1.0);
    final aPitch = (1 - (pitch / 25)).clamp(0.0, 1.0);
    return ((aYaw + aPitch) / 2).clamp(0.0, 1.0);
  }
}
