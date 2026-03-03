import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import 'my_tickets_page.dart';

class CheckoutPage extends StatelessWidget {
  final Movie movie;
  final Session session;
  final List<String> seats;

  const CheckoutPage({
    super.key,
    required this.movie,
    required this.session,
    required this.seats,
  });

  String fmtTime(DateTime dt) =>
      '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final total = seats.length * session.price;

    return Scaffold(
      appBar: AppBar(title: const Text('Подтверждение')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(movie.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Text('Сеанс: ${fmtTime(session.startTime)} • ${session.hall}'),
            const SizedBox(height: 8),
            Text('Места: ${seats.join(', ')}'),
            const SizedBox(height: 12),
            Text('Итого: $total ₸', style: Theme.of(context).textTheme.titleMedium),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Забронировать'),
                onPressed: () {
                  // Пока просто показываем экран "Мои билеты"
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const MyTicketsPage()),
                        (route) => route.isFirst,
                  );
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Бронь создана (заглушка)')),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}