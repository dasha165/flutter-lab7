import 'dart:io';
import 'package:camera/camera.dart';
import 'package:hive/hive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class CameraScreen extends StatefulWidget {
  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;
  XFile? _imageFile;
  String? _savedPath;

  @override
  void initState() {
    super.initState();
    _initCamera();
  }

  Future<void> _initCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) return;
      _controller = CameraController(cameras.first, ResolutionPreset.medium);
      _initializeControllerFuture = _controller!.initialize();
      if (mounted) setState(() {});
    } catch (e) {
      print('Ошибка камеры: $e');
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future<void> _takePicture() async {
    try {
      await _initializeControllerFuture;
      final image = await _controller!.takePicture();

      // Сохраняем в Documents
      final dir = await getApplicationDocumentsDirectory();
      final fileName = 'sky_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final savedPath = p.join(dir.path, fileName);
      await File(image.path).copy(savedPath);

      // Сохраняем путь в Hive
      final box = Hive.box('weather_history');
      final List<dynamic> raw = box.get('photos', defaultValue: []);
      final list = raw.map((e) => Map<String, dynamic>.from(e)).toList();
      list.add({
        'path': savedPath,
        'date': DateTime.now().toIso8601String(),
      });
      await box.put('photos', list);

      setState(() {
        _imageFile = image;
        _savedPath = savedPath;
      });
      print('Фото сохранено: $savedPath');
    } catch (e) {
      print('Ошибка съёмки: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Сфотографировать небо'),
        centerTitle: true,
      ),
      body: _imageFile != null
          ? Column(
              children: [
                Expanded(child: Image.file(File(_imageFile!.path))),
                if (_savedPath != null)
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text('Сохранено: $_savedPath',
                        style: TextStyle(fontSize: 12)),
                  ),
                Padding(
                  padding: EdgeInsets.all(16),
                  child: ElevatedButton.icon(
                    onPressed: () => setState(() {
                      _imageFile = null;
                      _savedPath = null;
                    }),
                    icon: Icon(Icons.camera_alt),
                    label: Text('Сфотографировать ещё'),
                  ),
                ),
              ],
            )
          : FutureBuilder<void>(
              future: _initializeControllerFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  if (_controller != null && _controller!.value.isInitialized) {
                    return CameraPreview(_controller!);
                  }
                  return Center(child: Text('Камера недоступна'));
                }
                return Center(child: CircularProgressIndicator());
              },
            ),
      floatingActionButton: _imageFile == null
          ? FloatingActionButton(
              onPressed: _takePicture,
              child: Icon(Icons.camera_alt),
            )
          : null,
    );
  }
}