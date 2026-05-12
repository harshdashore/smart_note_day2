class NoteEntity {
  final int id;
  final String title;
  final bool isFavorite;

  const NoteEntity({
    required this.id,
    required this.title,
    required this.isFavorite,
  });
}