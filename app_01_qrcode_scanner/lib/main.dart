import 'package:flutter/material.dart';

import 'scan_qr_code.dart';
import 'generate_qr_code.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'QR Code Scanner and Generator',
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('QR Code Scanner and Generator'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () {
              setState(() {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => ScanQrCode()));
              });
            }, child: Text('Scan QR Code')),
            SizedBox(height: 40,),
            ElevatedButton(onPressed: () {
              setState(() {
                Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => GenerateQrCode()));
              });
            }, child: Text('Generate QR Code')),
          ],
        ),
      ),
    );
  }
}