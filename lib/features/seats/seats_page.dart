import 'package:flutter/material.dart';
import '../../data/mock_data.dart';
import '../booking/checkout_page.dart';

class SeatsPage extends StatefulWidget {
  final Movie movie;
  final Session session;
  const SeatsPage({super.key, required this.movie, required this.session});

  @override
  State<SeatsPage> createState() => _SeatsPageState();
}

class _SeatsPageState extends State<SeatsPage> {
  // Простая сетка 6x8
  static const rows = 6;
  static const cols = 8;

  final Set<String> taken = {'2-3', '2-4', '3-5', '5-1'}; // занятые (заглушка)
  final Set<String> selected = {};

  String keyOf(int r, int c) => '$r-$c';

  @override
  Widget build(BuildContext context) {
    final total = selected.length * widget.session.price;

    return Scaffold(
      appBar: AppBar(title: const Text('Выбор мест')),
      body: Column(
        children: [
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.black12,
              ),
              child: const Text('Экран'),
            ),
          ),
          const SizedBox(height: 12),

          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: List.generate(rows, (r) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(cols, (c) {
                          final k = keyOf(r, c);
                          final isTaken = taken.contains(k);
                          final isSel = selected.contains(k);

                          return Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 4),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(10),
                              onTap: isTaken
                                  ? null
                                  : () {
                                setState(() {
                                  if (isSel) {
                                    selected.remove(k);
                                  } else {
                                    selected.add(k);
                                  }
                                });
                              },
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 150),
                                width: 28,
                                height: 28,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: isTaken
                                      ? Colors.grey.shade400
                                      : isSel
                                      ? Colors.red.shade400
                                      : Colors.grey.shade200,
                                  border: Border.all(color: Colors.black12),
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    selected.isEmpty
                        ? 'Выберите места'
                        : 'Выбрано: ${selected.length} • Итого: $total ₸',
                  ),
                ),
                FilledButton(
                  onPressed: selected.isEmpty
                      ? null
                      : () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CheckoutPage(
                          movie: widget.movie,
                          session: widget.session,
                          seats: selected.toList(),
                        ),
                      ),
                    );
                  },
                  child: const Text('Далее'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}