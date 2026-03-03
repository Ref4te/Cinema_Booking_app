class Movie {
  final String id;
  final String title;
  final String posterUrl;
  final String description;
  final int durationMin;

  Movie({
    required this.id,
    required this.title,
    required this.posterUrl,
    required this.description,
    required this.durationMin,
  });
}

class Session {
  final String id;
  final String movieId;
  final DateTime startTime;
  final String hall;
  final int price;

  Session({
    required this.id,
    required this.movieId,
    required this.startTime,
    required this.hall,
    required this.price,
  });
}

final mockMovies = <Movie>[
  Movie(
    id: '1',
    title: 'Dune: Part Two',
    posterUrl: 'https://picsum.photos/300/450?1',
    description: 'Эпичное продолжение истории Пола Атрейдеса на Арракисе.',
    durationMin: 166,
  ),
  Movie(
    id: '2',
    title: 'Oppenheimer',
    posterUrl: 'https://picsum.photos/300/450?2',
    description: 'История создателя атомной бомбы и моральной цены открытия.',
    durationMin: 180,
  ),
  Movie(
    id: '3',
    title: 'Spider-Man',
    posterUrl: 'https://picsum.photos/300/450?3',
    description: 'Супергеройское приключение с экшеном и юмором.',
    durationMin: 140,
  ),
];

List<Session> mockSessionsForMovie(String movieId) {
  final now = DateTime.now();
  DateTime at(int hour, int minute) =>
      DateTime(now.year, now.month, now.day, hour, minute);

  return [
    Session(id: 's1', movieId: movieId, startTime: at(12, 30), hall: 'Зал 1', price: 1500),
    Session(id: 's2', movieId: movieId, startTime: at(15, 10), hall: 'Зал 2', price: 1800),
    Session(id: 's3', movieId: movieId, startTime: at(19, 45), hall: 'Зал 3', price: 2200),
  ];
}