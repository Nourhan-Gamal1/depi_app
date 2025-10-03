import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:depi_app/data/notemodel.dart';
import 'package:depi_app/logic/createnote/state.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateNoteCubit extends Cubit<CreateNoteStates> {
  CreateNoteCubit() : super(CreateNoteInitialState());

  ///function to set note data to firebase by UI ==> notemodel(toJson) ==> Function
  Future createNoteData({required NoteModel notes_model}) async {
    emit(CreateNoteLoadingState());
    try {
      FirebaseFirestore.instance.collection('notes').add(notes_model.toJson());
      emit(CreateNoteSuccessState());
    } catch (e) {
      emit(CreateNoteErrorState(err: e.toString()));
    }
  }
}
