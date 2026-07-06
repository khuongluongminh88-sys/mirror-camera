import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'pages/mirror_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final cameras = await availableCameras();

  runApp(MirrorApp(cameras: cameras));
}

class MirrorApp extends StatelessWidget {
  const MirrorApp({
    super.key,
    required this.cameras,
  });

  final List<CameraDescription> cameras;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mirror Camera',
      theme: ThemeData.dark(),
      home: MirrorPage(
        cameras: cameras,
      ),
    );
  }
}