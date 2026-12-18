import 'dart:io';
import 'package:hive/hive.dart';
import 'package:material_ui/material_ui.dart';

class GalleryScreen extends StatefulWidget {
  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  List<Map<String, dynamic>> _photos = [];

  @override
  void initState() {
    super.initState();
    _loadPhotos();
  }

  void _loadPhotos() {
    final box = Hive.box('weather_history');
    final List<dynamic> raw = box.get('photos', defaultValue: []);
    setState(() {
      _photos = raw.map((e) => Map<String, dynamic>.from(e)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Мои фото неба'),
        centerTitle: true,
      ),
      body: _photos.isEmpty
          ? Center(child: Text('Нет сохранённых фото'))
          : GridView.builder(
              padding: EdgeInsets.all(8),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: _photos.length,
              itemBuilder: (context, index) {
                final photo = _photos[index];
                final file = File(photo['path']);
                if (!file.existsSync()) {
                  return Container(
                    color: Colors.grey,
                    child: Center(child: Text('Файл удалён')),
                  );
                }
                return ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    file,
                    fit: BoxFit.cover,
                  ),
                );
              },
            ),
    );
  }
}