import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:smart_note_day2/features/notes/data/datasource/note_remote_datasource.dart';
import 'features/notes/data/repositories/note_repository_impl.dart';
import 'features/notes/domain/repositories/note_repository.dart';
import 'features/notes/domain/usecases/get_notes.dart';
import 'features/notes/presentation/bloc/note_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Dio
  sl.registerLazySingleton(() => Dio());

  // DataSource
  sl.registerLazySingleton<NoteRemoteDataSource>(
    () => NoteRemoteDataSourceImpl(sl()),
  );

  // Repository
  sl.registerLazySingleton<NoteRepository>(
    () => NoteRepositoryImpl(remoteDataSource: sl()),
  );

  // UseCase
  sl.registerLazySingleton(() => GetNotes(sl()));

  // Bloc
  sl.registerFactory(() => NoteBloc(sl()));
}
