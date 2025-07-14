class TorrentModel {
  final String url;
  final String quality;
  final String type;
  final String size;
  final int seeds;
  final int peers;

  TorrentModel({
    required this.url,
    required this.quality,
    required this.type,
    required this.size,
    required this.seeds,
    required this.peers,
  });

  factory TorrentModel.fromJson(Map<String, dynamic> json) {
    return TorrentModel(
      url: json['url'],
      quality: json['quality'],
      type: json['type'],
      size: json['size'],
      seeds: json['seeds'],
      peers: json['peers'],
    );
  }
}
