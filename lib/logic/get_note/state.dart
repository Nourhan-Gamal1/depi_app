import 'package:depi_app/data/notemodel.dart';

class GetNoteState {}

class GetNoteInitialState extends GetNoteState {}

class GetNoteLoadingState extends GetNoteState {}

class GetNoteSuccessState extends GetNoteState {
  List<NoteModel> noteList;
  GetNoteSuccessState({required this.noteList});
}

class GetNoteErrorState extends GetNoteState {
  String err;
  GetNoteErrorState({required this.err});
}
