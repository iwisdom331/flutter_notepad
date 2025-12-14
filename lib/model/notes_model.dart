class Notes {
  final String id;
  String content;
  DateTime date;
  bool isFavorite;
  String? audioPath;

  Notes({
    required this.id,
    required this.content,
    required this.date,
    this.isFavorite = false,
    this.audioPath,
  });
}
