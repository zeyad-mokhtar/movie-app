import 'TorrentModel.dart';
import 'cast_model.dart';

class MovieDetailsModel {
  final int id;
  final String title;
  final String description;
  final String coverImage;
  final String backgroundImage;
  final double rating;
  final int year;
  final int runtime;
  final List<String> genres;
  final String language;
  final String trailerCode;
  final int likeCount;
  final List<TorrentModel> torrents;
  final List<String> snapshots;
  final List<CastModel> cast;

  MovieDetailsModel({
    required this.id,
    required this.title,
    required this.description,
    required this.coverImage,
    required this.backgroundImage,
    required this.rating,
    required this.year,
    required this.runtime,
    required this.genres,
    required this.language,
    required this.trailerCode,
    required this.likeCount,
    required this.torrents,
    required this.snapshots,
    required this.cast,
  });

  factory MovieDetailsModel.fromJson(Map<String, dynamic> json) {
    final snapshots = <String>[
      if (json['large_screenshot_image1'] != null)
        json['large_screenshot_image1'],
      if (json['large_screenshot_image2'] != null)
        json['large_screenshot_image2'],
      if (json['large_screenshot_image3'] != null)
        json['large_screenshot_image3'],
    ];

    return MovieDetailsModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: (json['description_full']?.toString().isNotEmpty ?? false)
          ? json['description_full']
          : json['description_intro'] ?? '',
      coverImage: json['large_cover_image'] ?? '',
      backgroundImage: json['background_image'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      year: json['year'] ?? 0,
      runtime: json['runtime'] ?? 0,
      genres: List<String>.from(json['genres'] ?? []),
      language: json['language'] ?? '',
      trailerCode: json['yt_trailer_code'] ?? '',
      likeCount: json['like_count'] ?? 0,
      torrents: (json['torrents'] as List<dynamic>?)
          ?.map((t) => TorrentModel.fromJson(t))
          .toList() ??
          [],
      snapshots: snapshots,
      cast: (json['cast'] as List<dynamic>?)
          ?.map((actor) => CastModel.fromJson(actor))
          .toList() ??
          [],
    );
  }
}

