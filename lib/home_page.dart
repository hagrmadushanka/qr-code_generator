import 'package:flutter/material.dart';
import 'package:qr_code_generator/generate_qr_code.dart';
import 'package:qr_code_generator/scan_qr_code.dart';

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
        title: Text("QR Code Scanner and Generator"),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Scan QR code
            ElevatedButton(
              onPressed: () {
                setState(() {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => ScanQrCode()));
                });
              },
              child: Text("Scan QR Code"),
            ),

            const SizedBox(height: 16),

            //Generate QR CODE
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => const GenerateQrCode(),
                  ),
                );
              },
              child: const Text("Generate QR Code "),
            ),
          ],
        ),
      ),
    );
  }
}
