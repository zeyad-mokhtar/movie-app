class FavouriteMovieModel {
  final String? movieId;
  final String? name;
  final double? rating;
  final String? imageUrl;
  final String? year;

  FavouriteMovieModel({
     this.movieId,
     this.name,
     this.rating,
     this.imageUrl,
    this.year,
  });

  Map<String, dynamic> toJson() {
    return {
      "movieId": movieId,
      "name": name,
      "rating": rating,
      "imageURL": imageUrl,
      "year": year,
    };
  }
  factory FavouriteMovieModel.fromJson(Map<String, dynamic> json) {
    return FavouriteMovieModel(
      movieId: json['movieId'],
      name: json['name'],
      rating: (json['rating'] as num).toDouble(),
      imageUrl: json['imageURL'],
      year: json['year'],
    );
  }

}
