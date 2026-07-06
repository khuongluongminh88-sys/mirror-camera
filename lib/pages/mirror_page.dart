import 'package:camera/camera.dart';
import 'package:flutter/material.dart';

import '../services/camera_service.dart';

class MirrorPage extends StatefulWidget {
  const MirrorPage({
    super.key,
    required this.cameras,
  });

  final List<CameraDescription> cameras;

  @override
  State<MirrorPage> createState() => _MirrorPageState();
}

class _MirrorPageState extends State<MirrorPage> {
  late CameraService cameraService;

  @override
  void initState() {
    super.initState();

    cameraService = CameraService(
      cameras: widget.cameras,
    );

    initCamera();
  }

  Future<void> initCamera() async {
    await cameraService.initCamera();

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> switchCamera() async {
    await cameraService.switchCamera();

    if (mounted) {
      setState(() {});
    }
  }

  @override
  void dispose() {
    cameraService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (cameraService.controller == null ||
        !cameraService.controller!.value.isInitialized) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Positioned.fill(
            child: CameraPreview(
              cameraService.controller!,
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              margin: const EdgeInsets.only(bottom: 30),
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
                vertical: 12,
              ),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(35),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: switchCamera,
                    icon: const Icon(
                      Icons.cameraswitch,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),

                  const SizedBox(width: 20),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.flip,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),

                  const SizedBox(width: 20),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.zoom_in,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}