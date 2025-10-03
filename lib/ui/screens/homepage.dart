import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:depi_app/core/utlis/colorsManager.dart';
import 'package:depi_app/logic/get_note/cubit.dart';
import 'package:depi_app/logic/get_note/state.dart';
import 'package:depi_app/ui/screens/createnote.dart';
import 'package:depi_app/ui/screens/login.dart';
import 'package:depi_app/ui/widgets/button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetNoteCubit()..getNote(),
      child: Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  AppButton(
                    ontap_func: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CreateNote()),
                      );
                    },
                    txt: 'Add Note',
                    width: 164,
                  ),
                  AppButton(
                    ontap_func: () async {
                      await FirebaseAuth.instance.signOut();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    },
                    txt: 'Logout',
                    width: 164,
                  ),
                ],
              ),

              BlocBuilder<GetNoteCubit, GetNoteState>(
                builder: (context, state) {
                  if (state is GetNoteLoadingState) {
                    return CircularProgressIndicator();
                  } else if (state is GetNoteSuccessState) {
                    return Container(
                      padding: EdgeInsets.all(10),
                      height: 700,
                      child: ListView.builder(
                        itemCount: state.noteList.length,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: EdgeInsets.all(5),
                            padding: EdgeInsets.all(10),
                            height: 80,
                            width: 290,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: ColorsManager.secondary,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  state.noteList[index].title,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      state.noteList[index].description,
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                    Text(
                                      '${state.noteList[index].createAt.hour}:${state.noteList[index].createAt.minute} ${state.noteList[index].createAt.hour >= 12 ? 'PM' : 'AM'.toString()}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                      ),
                                      
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  }
                  else if (state is GetNoteErrorState) {
                    return Text('Error: ${state.err}');
                  }
                  // Default widget if no state matches
                  
                  return SizedBox();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
