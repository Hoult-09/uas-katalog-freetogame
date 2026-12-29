class Game {
  final int id;
  final String title;
  final String thumbnail;
  final String shortDescription;
  final String genre;
  final String platform;

  Game({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.shortDescription,
    required this.genre,
    required this.platform,
  });

  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      id: json['id'],
      title: json['title'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      shortDescription: json['short_description'] ?? '',
      genre: json['genre'] ?? '',
      platform: json['platform'] ?? '',
    );
  }
}

class GameDetail {
  final int id;
  final String title;
  final String thumbnail;
  final String status;
  final String description;
  final String genre;
  final String platform;
  final String publisher;
  final String developer;
  final String releaseDate;
  final String gameUrl;
  final SystemRequirements? minimumSystemRequirements;
  final List<GameScreenshot> screenshots;

  GameDetail({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.status,
    required this.description,
    required this.genre,
    required this.platform,
    required this.publisher,
    required this.developer,
    required this.releaseDate,
    required this.gameUrl,
    this.minimumSystemRequirements,
    required this.screenshots,
  });

  factory GameDetail.fromJson(Map<String, dynamic> json) {
    return GameDetail(
      id: json['id'],
      title: json['title'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      status: json['status'] ?? '-',
      description: json['description'] ?? 'Tidak ada deskripsi.',
      genre: json['genre'] ?? '-',
      platform: json['platform'] ?? '-',
      publisher: json['publisher'] ?? '-',
      developer: json['developer'] ?? '-',
      releaseDate: json['release_date'] ?? '-',
      gameUrl: json['game_url'] ?? '',
      minimumSystemRequirements: json['minimum_system_requirements'] != null
          ? SystemRequirements.fromJson(json['minimum_system_requirements'])
          : null,
      screenshots: json['screenshots'] != null
          ? (json['screenshots'] as List)
              .map((item) => GameScreenshot.fromJson(item))
              .toList()
          : [],
    );
  }
}

class SystemRequirements {
  final String os;
  final String processor;
  final String memory;
  final String graphics;
  final String storage;

  SystemRequirements({
    required this.os,
    required this.processor,
    required this.memory,
    required this.graphics,
    required this.storage,
  });

  factory SystemRequirements.fromJson(Map<String, dynamic> json) {
    return SystemRequirements(
      os: json['os'] ?? '-',
      processor: json['processor'] ?? '-',
      memory: json['memory'] ?? '-',
      graphics: json['graphics'] ?? '-',
      storage: json['storage'] ?? '-',
    );
  }
}

class GameScreenshot {
  final int id;
  final String image;

  GameScreenshot({required this.id, required this.image});

  factory GameScreenshot.fromJson(Map<String, dynamic> json) {
    return GameScreenshot(
      id: json['id'],
      image: json['image'] ?? '',
    );
  }
}