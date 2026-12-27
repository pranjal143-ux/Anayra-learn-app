import 'package:flutter/material.dart';
import '../content/content.dart';
import 'activity_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("🌟 Anayra's Grade 1 Adventure")),
    body: Padding(
      padding: const EdgeInsets.all(20),
      child: ListView(children: [
        const Text('KOTI / HOME', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Kuuntele • ajattele • puhu • leiki', style: TextStyle(fontSize: 18)),
        const SizedBox(height: 20),
        FilledButton.icon(icon: const Icon(Icons.play_arrow), label: const Text('PLAY KOTI WORLD'), onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ActivityScreen()))),
        const SizedBox(height: 24),
        const Text('Adventure Map', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        ...worlds.asMap().entries.map((e) => Card(child: ListTile(leading: Text(e.key == 0 ? '🏠' : '🔒', style: const TextStyle(fontSize: 28)), title: Text(e.value), subtitle: Text(e.key == 0 ? '12 activities unlocked' : 'Unlock after KOTI practice')))),
      ]),
    ),
  );
}
