import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_note_day2/features/notes/domain/usecases/get_notes.dart';
import 'note_event.dart';
import 'note_state.dart';

class NoteBloc extends Bloc<NoteEvent, NoteState> {

  final GetNotes getNotes;

  NoteBloc(this.getNotes)
      : super(NoteInitial()) {

    on<FetchNotes>(_fetchNotes);
  }

  Future<void> _fetchNotes(
      FetchNotes event,
      Emitter<NoteState> emit,
      ) async {

    emit(NoteLoading());

    final result = await getNotes();

    result.fold(
          (failure) {
        emit(NoteError(failure.message));
      },
          (notes) {
        emit(NoteLoaded(notes));
      },
    );
  }
}