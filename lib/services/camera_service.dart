import 'package:camera/camera.dart';

class CameraService {
  CameraController? controller;

  final List<CameraDescription> cameras;

  int currentCamera = 0;

  CameraService({
    required this.cameras,
  });

  Future<void> initCamera() async {
    controller = CameraController(
      cameras[currentCamera],
      ResolutionPreset.high,
      enableAudio: false,
    );

    await controller!.initialize();
  }

  Future<void> switchCamera() async {
    currentCamera++;

    if (currentCamera >= cameras.length) {
      currentCamera = 0;
    }

    await controller?.dispose();

    await initCamera();
  }

  Future<void> dispose() async {
    await controller?.dispose();
  }
}