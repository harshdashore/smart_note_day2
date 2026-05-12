import 'package:dio/dio.dart';
import 'package:smart_note_day2/features/notes/data/models/note_model.dart';

abstract class NoteRemoteDataSource {
  Future<List<NoteModel>> getNotes();
}

class NoteRemoteDataSourceImpl
    implements NoteRemoteDataSource {

  final Dio dio;

  NoteRemoteDataSourceImpl(this.dio);

  @override
  Future<List<NoteModel>> getNotes() async {

    final response = await dio.get('/posts');
    //https://fakestoreapi.com/products
    final data = response.data as List;

    return data.map((e) {
      return NoteModel.fromJson(e);
    }).toList();
  }
}