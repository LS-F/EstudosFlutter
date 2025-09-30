
class ToplistModel {
  final int id;
  final String title;
  final String overview;
  final double voteAverage;
  final String posterPath;

  const ToplistModel({
    required this.id,
    required this.title,
    required this.overview,
    required this.voteAverage,
    required this.posterPath,
  });

  factory ToplistModel.fromJson(Map<String, dynamic> json) {
    return ToplistModel(
      id: json['id'] as int,
      title: (json['title'] ?? json['name'] ?? '') as String,
      overview: json['overview'] as String? ?? '',
      voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      posterPath: json['poster_path'] ?? '',
    );
  }

  String get fullPosterUrl =>
    posterPath.isNotEmpty ? "https://image.tmdb.org/t/p/w500$posterPath" : "";
}
