import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:smart_note_day2/core/error/exceptions.dart';
import 'package:smart_note_day2/core/error/failures.dart';
import 'package:smart_note_day2/features/notes/data/datasource/note_remote_datasource.dart';
import 'package:smart_note_day2/features/notes/domain/entities/note_entity.dart';
import 'package:smart_note_day2/features/notes/domain/repositories/note_repository.dart';

class NoteRepositoryImpl implements NoteRepository {
  final NoteRemoteDataSource remoteDataSource;

  NoteRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<NoteEntity>>> getNotes() async {
    try {
      final notes = await remoteDataSource.getNotes();
      return Right(notes);
    } on DioException catch (e) {
      return Left(ServerFailure(e.message ?? "Server Error"));
    } on ServerException {
      return Left(ServerFailure("Server Exception"));
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }
}
