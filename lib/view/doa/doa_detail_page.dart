import 'package:flutter/material.dart';
import '../../model/doa_model.dart';

class DoaDetailPage extends StatelessWidget {
  final DoaModel doa;
  const DoaDetailPage({super.key, required this.doa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(doa.judul)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Container Teks Arab
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.teal.withOpacity(0.05),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Text(
                doa.arab,
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  height: 1.8,
                ),
              ),
            ),
            const SizedBox(height: 20),
            // Teks Latin
            const Text("Latin:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
            const SizedBox(height: 5),
            Text(doa.latin, style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 16)),
            const Divider(height: 40),
            // Teks Arti
            const Text("Artinya:", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
            const SizedBox(height: 5),
            Text(doa.arti, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}