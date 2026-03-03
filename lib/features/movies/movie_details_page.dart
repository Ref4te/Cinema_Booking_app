import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../sessions/sessions_page.dart';

class MovieDetailsPage extends StatelessWidget {
  final Movie movie;
  const MovieDetailsPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(movie.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.network(
              movie.posterUrl,
              height: 320,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 320,
                color: Colors.black12,
                alignment: Alignment.center,
                child: const Icon(Icons.image_not_supported_outlined, size: 40),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Text('${movie.durationMin} мин',
                  style: Theme.of(context).textTheme.bodyMedium),
              const Spacer(),
              FilledButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => SessionsPage(movie: movie)),
                  );
                },
                child: const Text('Выбрать сеанс'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text('Описание', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 6),
          Text(movie.description),
        ],
      ),
    );
  }
}