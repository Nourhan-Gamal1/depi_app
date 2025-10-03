// // import 'package:depi_app/core/utlis/colorsManager.dart';
// // import 'package:depi_app/data/notemodel.dart';
// // import 'package:depi_app/logic/createnote/cubit.dart';
// // import 'package:depi_app/logic/createnote/state.dart';
// // import 'package:depi_app/ui/screens/homepage.dart';
// // import 'package:depi_app/ui/widgets/button.dart';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_bloc/flutter_bloc.dart';
// // import 'package:image_picker/image_picker.dart';

// // class CreateNote extends StatefulWidget {
// //   CreateNote({super.key});

// //   @override
// //   State<CreateNote> createState() => _CreateNoteState();
// // }

// // class _CreateNoteState extends State<CreateNote> {
// //   TextEditingController headLineController = TextEditingController();

// //   TextEditingController descriptionController = TextEditingController();

// //   XFile? selectMedia;

// //   Future selectMediaGallery() async {
// //     ImagePicker picker = ImagePicker();
// //     selectMedia = await picker.pickImage(source: ImageSource.gallery);
// //     setState(() {});
// //   }

// //   Future selectMediaCamera() async {
// //     ImagePicker picker = ImagePicker();
// //     selectMedia = await picker.pickImage(source: ImageSource.camera);
// //     setState(() {});
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return BlocProvider(
// //       create: (context) => CreateNoteCubit(),
// //       child: BlocConsumer<CreateNoteCubit, CreateNoteState>(
// //         listener: (context, state) {
// //           if (state is CreateNoteSuccessState) {
// //             ScaffoldMessenger.of(context).showSnackBar(
// //               SnackBar(content: Text("Your Note Was Creates Successfully")),
// //             );
// //             Navigator.push(
// //               context,
// //               MaterialPageRoute(builder: (context) => HomePage()),
// //             );
// //           } else if (state is CreateNoteErrorState) {
// //             ScaffoldMessenger.of(context).showSnackBar(
// //               SnackBar(
// //                 content: Text("Something went wrong, please try again !"),
// //               ),
// //             );
// //           }
// //         },
// //         builder: (context, state) {
// //           return Scaffold(
// //             body: Padding(
// //               padding: const EdgeInsets.all(20),
// //               child: Column(
// //                 spacing: 10,
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 mainAxisAlignment: MainAxisAlignment.center,
// //                 children: [
// //                   Text(
// //                     'Create New Note ',
// //                     style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
// //                   ),
// //                   SizedBox(height: 10),
// //                   Text(
// //                     'Head line',
// //                     style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
// //                   ),
// //                   TextFormField(
// //                     controller: headLineController,
// //                     decoration: InputDecoration(
// //                       fillColor: const Color.fromARGB(60, 96, 125, 139),
// //                       filled: true,
// //                       hintText: 'Enter Note Address',
// //                       border: OutlineInputBorder(
// //                         borderRadius: BorderRadius.circular(10),
// //                       ),
// //                     ),
// //                   ),
// //                   SizedBox(height: 10),

// //                   Text(
// //                     'Description',
// //                     style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
// //                   ),
// //                   SizedBox(
// //                     height: 400,

// //                     child: TextFormField(
// //                       controller: descriptionController,
// //                       maxLines: 10,
// //                       decoration: InputDecoration(
// //                         fillColor: const Color.fromARGB(60, 96, 125, 139),
// //                         filled: true,
// //                         hintText: 'Enter Your Description',
// //                         border: OutlineInputBorder(
// //                           borderRadius: BorderRadius.circular(10),
// //                         ),
// //                       ),
// //                     ),
// //                   ),
// //                   Center(
// //                     child: AppButton(
// //                       func: () {
// //                         showDialog(
// //                           context: context,
// //                           builder: (context) {
// //                             return AlertDialog(
// //                               content: Container(
// //                                 height: 140,
// //                                 decoration: BoxDecoration(
// //                                   color: ColorsManager.primary,
// //                                   borderRadius: BorderRadius.circular(10),
// //                                 ),
// //                                 child: Column(
// //                                   children: [
// //                                     InkWell(
// //                                       onTap: () {
// //                                         selectMediaCamera();
// //                                         Navigator.pop(context);
// //                                       },
// //                                       child: Container(
// //                                         width: 160,
// //                                         height: 50,
// //                                         decoration: BoxDecoration(
// //                                           color: ColorsManager.primary,
// //                                           borderRadius: BorderRadius.circular(
// //                                             10,
// //                                           ),
// //                                         ),
// //                                         child: Center(
// //                                           child: Text(
// //                                             'Camera',
// //                                             style: TextStyle(
// //                                               color: Colors.white,
// //                                               fontSize: 18,
// //                                               fontWeight: FontWeight.bold,
// //                                             ),
// //                                           ),
// //                                         ),
// //                                       ),
// //                                     ),
// //                                   ],
// //                                 ),
// //                               ),
// //                             );
// //                           },
// //                         );
// //                       },
// //                       txt: 'Select Media',
// //                     ),
// //                   ),
// //                   Center(
// //                     child: (state is CreateNoteLoadingState)
// //                         ? CircularProgressIndicator()
// //                         : AppButton(
// //                             func: () {
// //                               context.read<CreateNoteCubit>().createNoteData(
// //                                 notes: NoteModel(
// //                                   createAt: DateTime.now(),
// //                                   description: descriptionController.text,
// //                                   headLine: headLineController.text,
// //                                 ),
// //                               );
// //                             },
// //                             txt: 'Create',
// //                           ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           );
// //         },
// //       ),
// //     );
// //   }
// // }

import 'dart:io';

import 'package:depi_app/core/utlis/colorsManager.dart';
import 'package:depi_app/data/notemodel.dart';
import 'package:depi_app/logic/createnote/cubit.dart';
import 'package:depi_app/logic/createnote/state.dart';
import 'package:depi_app/ui/screens/homepage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/src/provider.dart';

class CreateNote extends StatelessWidget {
  CreateNote({super.key});

  TextEditingController titleController = TextEditingController();

  TextEditingController descriptionController = TextEditingController();

  // XFile ? selectedMedia;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CreateNoteCubit(),
      child: BlocConsumer<CreateNoteCubit, CreateNoteStates>(
        listener: (context, state) {
          if (state is CreateNoteSuccessState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Your Note Was Creates Successfully")),
            );
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => HomePage()),
            );
          } else if (state is CreateNoteErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text("Something went wrong, please try again !"),
              ),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(42),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 100),
                    Text(
                      'Create New Note ',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 17),
                    Text(
                      'Title',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),

                    Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      height: 50,
                      child: TextField(
                        controller: titleController,
                        decoration: InputDecoration(
                  fillColor: ColorsManager.secondary,
                          filled: true,
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: Color.fromARGB(255, 225, 225, 225),
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color.fromARGB(255, 18, 46, 207),
                              width: 1,
                            ),
                          ),

                          hintText: 'Enter Note Title',
                          hintStyle: TextStyle(
                            color: Color.fromARGB(255, 122, 122, 122),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 17),
                    Text(
                      'Description',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w400,
                        color: Colors.black,
                      ),
                    ),

                    Container(
                      margin: EdgeInsets.symmetric(vertical: 10),
                      height: 190,
                      child: TextField(
                        expands: true,
                        maxLines: null,
                        textAlignVertical: TextAlignVertical.top,
                        controller: descriptionController,
                        decoration: InputDecoration(
                          fillColor: Color.fromARGB(59, 179, 195, 217),
                          filled: true,
                          contentPadding: EdgeInsets.all(10),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: Color(0xffE1E1E1),
                              width: 1,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide(
                              color: Color(0xffE1E1E1),
                              width: 1,
                            ),
                          ),

                          hintText: 'Enter Your Description',
                          hintStyle: TextStyle(
                            color: Color.fromARGB(255, 122, 122, 122),
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),

                    //Spacer(),
                    SizedBox(height: 10),
                    //  selectedMedia != null? Image.file(File(selectedMedia!.path)):SizedBox(height: 10),
                    //   selectedMedia != null ? SizedBox(height: 10,) : SizedBox(height: 0,),

                    // InkWell(
                    //   onTap: () {
                    //     showDialog(context: context, builder: (BuildContext context){
                    //       return AlertDialog(
                    //         content: Container(
                    //           height: 140,
                    //           child: Column(
                    //             mainAxisAlignment: MainAxisAlignment.center,
                    //             children: [
                    //               InkWell(

                    //                 child: Container(
                    //                   width: 160,
                    //                   height: 50,
                    //                   decoration: BoxDecoration(
                    //                     color: ColorsManager.primary,
                    //                     borderRadius: BorderRadius.circular(10),
                    //                   ),
                    //                   child: Center(
                    //                     child: Text("Camera",
                    //                     style: TextStyle(
                    //                       color: Colors.white,
                    //                       fontSize: 18,
                    //                       fontWeight: FontWeight.bold
                    //                     ),
                    //                     ),
                    //                   ),
                    //                 ),
                    //                 onTap: (){
                    //                   // selectMediaCamera();
                    //                   Navigator.pop(context);
                    //                 },
                    //               ),
                    //               SizedBox(
                    //                 height: 12,
                    //               ),
                    //               InkWell(

                    //                 child: Container(
                    //                   width: 160,
                    //                   height: 50,
                    //                   decoration: BoxDecoration(
                    //                     color: ColorsManager.primary,
                    //                     borderRadius: BorderRadius.circular(10),
                    //                   ),
                    //                   child: Center(
                    //                     child: Text("Gallery",
                    //                       style: TextStyle(
                    //                           color: Colors.white,
                    //                           fontSize: 18,
                    //                           fontWeight: FontWeight.bold
                    //                       ),
                    //                     ),
                    //                   ),
                    //                 ),
                    //                 onTap: (){
                    //                   // selectMediaGallery();
                    //                   Navigator.pop(context);

                    //                 },
                    //               ),

                    //             ],
                    //           ),
                    //         ),
                    //       );
                    //     });

                    //   },
                    InkWell(
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: ColorsManager.primary,
                        ),
                        child: Text(
                          'Select Media',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    //  AppButton(function: (){
                    //   context.read<CreateNoteCubit>().createNoteData(notes: NoteModel(
                    //       description: descriptionController.text,
                    //       createAt: DateTime.now(), headLine: headlineController.text));
                    // }, txt: "Create", func: (){},);
                    SizedBox(height: 10),
                    InkWell(
                      onTap: () {
                        context.read<CreateNoteCubit>().createNoteData(
                              notes_model: NoteModel(
                                createAt: DateTime.now(),
                                description: descriptionController.text,
                                title: titleController.text,
                              ),
                            );
                      },
                      child: Container(
                        alignment: Alignment.center,
                        width: double.infinity,
                        height: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: ColorsManager.primary,
                        ),
                        child: (state is CreateNoteLoadingState)
                            ? CircularProgressIndicator()
                            : Text(
                                'Create',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white,
                                ),
                              ),
                      ),
                    ),

                    // (state is CreateNoteLoadingState) ? Center(child: CircularProgressIndicator()) : AppButton(function: (){
                    //   context.read<CreateNoteCubit>().createNoteData(notes: NoteModel(
                    //       description: descriptionController.text,
                    //       createAt: DateTime.now(), headLine: headlineController.text));
                    // }, txt: "Create", func: (){},)
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
