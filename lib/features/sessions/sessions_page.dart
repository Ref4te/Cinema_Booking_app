import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../seats/seats_page.dart';

class SessionsPage extends StatelessWidget {
  final Movie movie;
  const SessionsPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    final sessions = mockSessionsForMovie(movie.id);

    String fmtTime(DateTime dt) =>
        '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(title: const Text('Сеансы')),
      body: ListView.separated(
        padding: const EdgeInsets.all(12),
        itemCount: sessions.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final s = sessions[i];
          return Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: ListTile(
              title: Text('${fmtTime(s.startTime)} • ${s.hall}'),
              subtitle: Text('Цена: ${s.price} ₸'),
              trailing: const Icon(Icons.event_seat_outlined),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SeatsPage(movie: movie, session: s),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}