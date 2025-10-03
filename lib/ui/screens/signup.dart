import 'package:depi_app/logic/signUp/cubit.dart';
import 'package:depi_app/logic/signUp/state.dart';
import 'package:depi_app/ui/screens/homepage.dart';
import 'package:depi_app/ui/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUp extends StatefulWidget {
  SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passController = TextEditingController();

  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider(
        create: (context) => SignUpCubit(),
        child: BlocConsumer<SignUpCubit, SignUpStates>(
          listener: (context, state) {
            if (state is SignUpSuccessState) {
              ScaffoldMessenger.of( context).showSnackBar(
                SnackBar(content: Text('Sign Up Successfully')),
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            } else if (state is SignUpErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.err)),
              );
            }
          },
          builder: (context, state) { 
            return Scaffold(
              appBar: AppBar(title: Text('Sign Up')),
              body: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  spacing: 10,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 40),
                    Text(
                      'Your Email',
                      style: TextStyle(
                        fontSize: 15.28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      width: 340,
                      child: TextFormField(
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Email is required';
                          }

                          bool emailValid = RegExp(
                            r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                          ).hasMatch(value);
                          if (!emailValid) {
                            return 'Enter a valid email';
                          }
                          return null;
                        },
                        controller: emailController,
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color.fromRGBO(225, 225, 225, 1),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hintText: 'Enter your email',
                          hintStyle: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Password',
                      style: TextStyle(
                        fontSize: 15.28,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(
                      width: 340,
                      child: TextFormField(
                        controller: passController,
                        obscureText: isVisible? false:true,
                        decoration: InputDecoration(
                          suffixIcon: IconButton(
                            onPressed: () {
                              // toggle password visibility
                              setState(() {
                                  isVisible = !isVisible; 
                              });
                            
                            },
                            icon: Icon(isVisible ? Icons.visibility : Icons.visibility_off,
                            color: Color.fromRGBO(108, 108, 108, 1)),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Color.fromRGBO(225, 225, 225, 1),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          hintText: 'Enter your password',

                          hintStyle: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        SizedBox(width: 220),
                        Text(
                          'Forgot password?',
                          style: TextStyle(
                            fontSize: 13.65,
                            fontWeight: FontWeight.w600,
                            color: Colors.blue,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 40),
              (state is SignUpLoadingState)?CircularProgressIndicator():  AppButton(ontap_func: (){
                    context.read<SignUpCubit>().signUp(
                          email: emailController.text,
                          pass: passController.text,
                        );
                }, txt: 'Continue')
              ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
