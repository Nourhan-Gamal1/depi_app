import 'package:depi_app/logic/Login/cubit.dart';
import 'package:depi_app/logic/Login/state.dart';
import 'package:depi_app/ui/screens/homepage.dart';
import 'package:depi_app/ui/screens/signup.dart';
import 'package:depi_app/ui/widgets/button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Login extends StatefulWidget {
  Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passController = TextEditingController();

  bool isVisible = false;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider(
        create: (context) => LoginCubit(),
        child: BlocConsumer<LoginCubit, LoginStates>(
          listener: (context, state) {
            if (state is LoginSuccessState) {
              ScaffoldMessenger.of( context).showSnackBar(
                SnackBar(content: Text('Login Successfully')),
              );
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => HomePage()),
              );
            } else if (state is LoginErrorState) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.err)),
              );
            }
          },
          builder: (context, state) { 
            return Scaffold(
              appBar: AppBar(title: Text('Log in')),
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
                  (state is LoginLoadingState)?Center(child: CircularProgressIndicator()):   AppButton(ontap_func: (){
                      context.read<LoginCubit>().Login(
                          email: emailController.text,
                          pass: passController.text,
                        );
                    }, txt: 'Continue'),
                              Container(
                      margin: EdgeInsets.symmetric(
                        vertical: 30,
                        horizontal: 50,
                      ),
                      width: 236.81698608398438,
                      height: 22,
                      child: Row(
                        // spacing: 10,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,

                        children: [
                          Container(
                            width: 93.58090209960938,
                            height: 1.53,
                            color: Color.fromRGBO(225, 225, 225, 1),
                          ),
                          Text(
                            'Or',
                            style: TextStyle(
                              color: Color.fromRGBO(225, 225, 225, 1),
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Container(
                            width: 93.58090209960938,
                            height: 1.53,
                            color: Color.fromRGBO(225, 225, 225, 1),
                          ),
                        ],
                      ),
                    ),
                  
            InkWell(
              onTap: () {
                // Handle sign up logic
                
              
              },
              child: Container(
                          width: 340,
                          height: 50,
                          decoration: BoxDecoration(
                          
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black),
                          ),
                          child: Center(
                            child:(state is LoginLoadingState)?CircularProgressIndicator(color: Colors.white,): Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.apple, ),
                                Text(
                                  'Login With Apple',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
            ),
                  
            InkWell(
              onTap: () {
                // Handle sign up logic
                
              
              },
              child: Container(
                          width: 340,
                          height: 50,
                          decoration: BoxDecoration(
                          
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black),
                          ),
                          child: Center(
                            child:(state is LoginLoadingState)?CircularProgressIndicator(color: Colors.white,): Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.g_mobiledata, ),
                                Text(
                                  'Login With Google',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
            ),
                  
                
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Don’t have an account? ',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => SignUp()),
                            );
                          },
                          child: Text(
                            'Sign up',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: Colors.blue,
                            ),
                          ),
                        ),
                      ],
                    ),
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

    



































// import 'package:depi_app/logic/login/cubit.dart';
// import 'package:depi_app/logic/login/state.dart';
// import 'package:depi_app/ui/screens/homepage.dart';
// import 'package:depi_app/ui/screens/Login.dart';
// import 'package:depi_app/ui/widgets/button.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// class Login extends StatelessWidget {
//   Login({super.key});
//   TextEditingController emailController = TextEditingController();
//   TextEditingController passController = TextEditingController();
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: BlocProvider(
//         create: (context) => LoginCubit(),
//         child: BlocConsumer<LoginCubit, LoginStates>(
//           listener: (context, state) {
//             if (state is LoginSuccessState) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text('Login Successfully')),
//               );
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => HomePage()),
//               );
//             } else if (state is LoginErrorState) {
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text(state.err)),
//               );
//             }
//           },
//           builder: (context, state) { 
//             return Scaffold(
//               appBar: AppBar(title: Text('Log in')),
//               body: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 30),
//                 child: Column(
//                   spacing: 10,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     SizedBox(height: 40),
//                     Text(
//                       'Your Email',
//                       style: TextStyle(
//                         fontSize: 15.28,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     SizedBox(
//                       width: 340,
//                       child: TextFormField(
//                             validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return 'Email is required';
//                     }

//                     bool emailValid = RegExp(
//                       r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
//                     ).hasMatch(value);
//                     if (!emailValid) {
//                       return 'Enter a valid email';
//                     }
//                     return null;
//                   },
//                         controller: emailController,
//                         decoration: InputDecoration(
//                           border: OutlineInputBorder(
//                             borderSide: BorderSide(
//                               color: Color.fromRGBO(225, 225, 225, 1),
//                             ),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           hintText: 'Enter your email',
//                           hintStyle: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 10),
//                     Text(
//                       'Password',
//                       style: TextStyle(
//                         fontSize: 15.28,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     SizedBox(
//                       width: 340,
//                       child: TextFormField(
//                         obscureText: true,
//                         controller: passController,
//                         decoration: InputDecoration(
//                           suffixIcon: Icon(
//                             Icons.visibility_off,
//                             color: Color.fromRGBO(225, 225, 225, 1),
//                           ),
//                           border: OutlineInputBorder(
//                             borderSide: BorderSide(
//                               color: Color.fromRGBO(225, 225, 225, 1),
//                             ),
//                             borderRadius: BorderRadius.circular(10),
//                           ),
//                           hintText: 'Enter your password',
//                           hintStyle: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                           ),
//                         ),
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         SizedBox(width: 220),
//                         Text(
//                           'Forgot password?',
//                           style: TextStyle(
//                             fontSize: 13.65,
//                             fontWeight: FontWeight.w600,
//                             color: Colors.blue,
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 40),
//                   // AppButton(func: (){
//                   //   context.read<LoginCubit>().Login(
//                   //         Email: emailController.text,
//                   //         pass: passController.text,
//                   //       );
//                   // }, txt: 'Continue'),
//                     Container(
//                       margin: EdgeInsets.symmetric(
//                         vertical: 30,
//                         horizontal: 50,
//                       ),
//                       width: 236.81698608398438,
//                       height: 22,
//                       child: Row(
//                         // spacing: 10,
//                         mainAxisAlignment: MainAxisAlignment.spaceAround,

//                         children: [
//                           Container(
//                             width: 93.58090209960938,
//                             height: 1.53,
//                             color: Color.fromRGBO(225, 225, 225, 1),
//                           ),
//                           Text(
//                             'Or',
//                             style: TextStyle(
//                               color: Color.fromRGBO(225, 225, 225, 1),
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           Container(
//                             width: 93.58090209960938,
//                             height: 1.53,
//                             color: Color.fromRGBO(225, 225, 225, 1),
//                           ),
//                         ],
//                       ),
//                     ),
//                     // Row(
//                     //   children: [
//                     //     Container(width: 20, height: 0, color: Colors.black),
//                     //     Text('or'),
//                     //     Divider(color: Color.fromRGBO(78, 85, 215, 1)),
//                     //   ],
//                     // ),
//               // AppButton(func: (){}, txt: 'Login with Apple'),
//               // AppButton(func: (){}, txt: 'Login with Google'),
                    
//                     Row(
//                       children: [
//                         Text(
//                           'Don’t have an account? ',
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w400,
//                           ),
//                         ),
//                         TextButton(
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(builder: (context) => Login()),
//                             );
//                           },
//                           child: Text(
//                             'Sign up',
//                             style: TextStyle(
//                               fontSize: 14,
//                               fontWeight: FontWeight.w400,
//                               color: Colors.blue,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
