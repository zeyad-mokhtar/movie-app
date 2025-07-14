class SimilarMovieModel {
  final int id;
  final String title;
  final String titleLong;
  final String coverImage;
  final String backgroundImage;
  final double rating;
  final int year;
  final List<String> genres;

  SimilarMovieModel({
    required this.id,
    required this.title,
    required this.titleLong,
    required this.coverImage,
    required this.backgroundImage,
    required this.rating,
    required this.year,
    required this.genres,
  });

  factory SimilarMovieModel.fromJson(Map<String, dynamic> json) {
    return SimilarMovieModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      titleLong: json['title_long'] ?? '',
      coverImage: json['medium_cover_image'] ?? '',
      backgroundImage: json['background_image'] ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      year: json['year'] ?? 0,
      genres: List<String>.from(json['genres'] ?? []),
    );
  }
}
