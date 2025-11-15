import 'package:flutter/material.dart';

void main() {
  runApp(const MusicCardApp());
}

class MusicCardApp extends StatelessWidget {
  const MusicCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.dark(),
      home: Scaffold(
        appBar: AppBar(title: const Text('Sedang memutar'), centerTitle: true),
        body: const Center(child: MusicInfoCard()),
      ),
    );
  }
}

class MusicInfoCard extends StatelessWidget {
  const MusicInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.album, size: 60, color: Colors.cyanAccent),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Di sini ada judul lagu',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  'Di sini ada nama artis',
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.favorite, color: Colors.redAccent, size: 30),
          ],
        ),
      ),
    );
  }
}
