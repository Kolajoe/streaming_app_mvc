import 'package:flutter/material.dart';

import '../models/emission.dart';

class DetailPage extends StatelessWidget {
  final Emission emission;

  const DetailPage({Key? key, required this.emission}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'hero-${emission.id}',
                child: Image.network(
                  emission.imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Container(color: Colors.grey),
                ),
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.favorite_border),
                onPressed: () {},
              ),
            ],
          ),
          SliverToBoxAdapter(
            child: Container(
              color: const Color(0xFF5E35B1),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    emission.nom,
                    style: const TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    emission.chaineRadio,
                    style: const TextStyle(fontSize: 16, color: Colors.white70),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final diffusion = emission.diffusions[index];
              return ListTile(
                leading: const Icon(Icons.volume_up),
                title: Text(diffusion.nom),
                trailing: Text("Date: ${diffusion.date}"),
              );
            }, childCount: emission.diffusions.length),
          ),
        ],
      ),
    );
  }
}
