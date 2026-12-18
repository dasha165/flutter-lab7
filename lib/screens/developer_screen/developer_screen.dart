import 'package:material_ui/material_ui.dart';

class DeveloperScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('О разработчике'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundColor: Colors.deepOrange.shade100,
                child: Icon(Icons.person, size: 60, color: Colors.deepOrange),
              ),
              SizedBox(height: 24),
              Text('Дарья Иванова',
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
              SizedBox(height: 12),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.deepOrange.shade50,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('Группа: ИСТУ-23',
                    style: TextStyle(
                        fontSize: 16, color: Colors.deepOrange.shade700)),
              ),
              SizedBox(height: 24),
              Card(
                elevation: 2,
                child: ListTile(
                  leading: Icon(Icons.email, color: Colors.deepOrange),
                  title: Text('Email'),
                  subtitle: Text('iondar.dasha@mail.ru'),
                ),
              ),
              SizedBox(height: 8),
              Card(
                elevation: 2,
                child: ListTile(
                  leading: Icon(Icons.school, color: Colors.deepOrange),
                  title: Text('Учебное заведение'),
                  subtitle: Text('ЧИ ФГБОУ ВО БГУ'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}