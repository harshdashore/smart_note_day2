import 'package:dartz/dartz.dart';
import 'package:smart_note_day2/core/error/failures.dart';
import 'package:smart_note_day2/features/notes/domain/entities/note_entity.dart';
import 'package:smart_note_day2/features/notes/domain/repositories/note_repository.dart';

class GetNotes {
  final NoteRepository repository;

  GetNotes(this.repository);

  Future<Either<Failure, List<NoteEntity>>> call() async {
    return await repository.getNotes();
  }
}