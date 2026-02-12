import 'package:flutter/material.dart';

class RoadmapScreen extends StatelessWidget {
  const RoadmapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Yol Haritası')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _RoadmapCard(title: '0-3 Ay', description: 'Temel alanını belirle, günlük çalışma rutini kur.'),
          _RoadmapCard(title: '3-12 Ay', description: 'Projeler üret, portföyünü ve CV’ni güçlendir.'),
          _RoadmapCard(title: '1-3 Yıl', description: 'Uzmanlaş, network oluştur ve kariyeri ölçekle.'),
        ],
      ),
    );
  }
}

class _RoadmapCard extends StatelessWidget {
  const _RoadmapCard({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const Icon(Icons.timeline_rounded),
        title: Text(title),
        subtitle: Text(description),
      ),
    );
  }
}
