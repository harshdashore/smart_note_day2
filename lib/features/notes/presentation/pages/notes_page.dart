import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/note_bloc.dart';
import '../bloc/note_event.dart';
import '../bloc/note_state.dart';

class NotesPage extends StatefulWidget {
  const NotesPage({super.key});

  @override
  State<NotesPage> createState() =>
      _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {

  @override
  void initState() {
    super.initState();

    context.read<NoteBloc>()
        .add(FetchNotes());
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Notes"),
      ),

      body: BlocBuilder<NoteBloc, NoteState>(
        builder: (_, state) {

          if (state is NoteLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is NoteError) {
            return Center(
              child: Text(state.message),
            );
          }

          if (state is NoteLoaded) {

            return ListView.builder(
              itemCount: state.notes.length,
              itemBuilder: (_, index) {

                final note = state.notes[index];

                return ListTile(
                  title: Text(note.title),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),
    );
  }
}