
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My First Flutter Application',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Laboratory Activity 0B'),
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FlutterLogo(size: 120),
              SizedBox(height: 24),
              Text(
                'Hello, Flutter!',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Kyle Reinne S. Diala',
                style: TextStyle(fontSize: 20),
              ),
              Text('INF246MWA'),
              SizedBox(height: 16),
              Text('My First Flutter Application'),
              Text('Mobile Programming | AY 2026-2027'),
            ],
          ),
        ),
      ),
    );
  }
}
