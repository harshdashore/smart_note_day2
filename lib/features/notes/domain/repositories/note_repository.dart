import 'package:dartz/dartz.dart';
import 'package:smart_note_day2/core/error/failures.dart';
import 'package:smart_note_day2/features/notes/domain/entities/note_entity.dart';

abstract class NoteRepository {
  Future<Either<Failure, List<NoteEntity>>> getNotes();
}