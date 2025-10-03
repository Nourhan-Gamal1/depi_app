import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:depi_app/data/notemodel.dart';
import 'package:depi_app/logic/get_note/state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GetNoteCubit extends Cubit<GetNoteState> {
  GetNoteCubit() : super(GetNoteInitialState());

  ///function to get notes from firebase firestore

  Future getNote() async {
    emit(GetNoteLoadingState());
    try {
        final response = await FirebaseFirestore.instance.collection('notes').get();
    final noteList = response.docs
        .map((docs) => NoteModel.fromJson(docs.data()))
        .toList();
    emit(GetNoteSuccessState(noteList: noteList));
    } catch (e) {
      emit(GetNoteErrorState(err: e.toString()));
    }
  
  }

  // Future getNote() async {
  //   emit(GetNoteLoadingState());
  //   try {
  //     final response =await FirebaseFirestore.instance.collection('notes').get();
  //     final notescomming = response.docs.map(
  //       (docs) => NoteModel.fromJson(docs.data()),
  //     ).toList();
  //     emit(GetNoteSuccessState(notes: notescomming));
  //   } catch (e) {
  //     emit(GetNoteErrorState(err: e.toString()));
  //   }
  // }
}
  // final respose = await FirebaseFirestore.instance
  //         .collection('notes')
  //         .get();
  //     final x = respose.docs
  //         .map((docs) => NoteModel.fromJson(docs.data()))
  //         .toList();
  //     emit(GetNoteSuccessState(notes: x));