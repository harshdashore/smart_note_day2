import 'package:smart_note_day2/features/notes/domain/entities/note_entity.dart';

class NoteModel extends NoteEntity {

  const NoteModel({
    required super.id,
    required super.title,
    required super.isFavorite,
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) {
    return NoteModel(
      id: json['id'],
      title: json['title'],
      isFavorite: false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "isFavorite": isFavorite,
    };
  }
}