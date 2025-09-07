

import 'package:dating_app/features/forgot_password_module/forgot_model/forgot_bloc.dart';
import 'package:dating_app/features/forgot_password_module/forgot_model/forgot_event.dart';
import 'package:dating_app/features/forgot_password_module/forgot_model/forgot_state.dart';
import 'package:dating_app/features/login_module/views/loginscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotScreen extends StatefulWidget {
  const ForgotScreen({super.key});

  @override
  State<ForgotScreen> createState() => _ForgotScreenState();
}

class _ForgotScreenState extends State<ForgotScreen> {
  TextEditingController emailController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: IconButton(
          onPressed: (){
            Navigator.pushReplacement(context, MaterialPageRoute(builder:(context)=>Loginscreen()));
          }, 
          icon: Icon(Icons.arrow_back,size: 27),
          ),
          title: Text("Forgot Password",style: TextStyle(fontSize: 19,color: Colors.black,fontWeight: FontWeight.bold)),
        ),
        body: BlocConsumer<ForgotBloc,ForgotState>(
          listener: (context,state){
            if(state is ForgotSuccessState){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content:Text("Reset link sent to your email")),
              );
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Loginscreen()));
            }else if(state is ForgotFailureState){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMsg)),
              );
            }
          },

          builder: (context,state){
            return SafeArea(
          child: Padding(
            padding: EdgeInsets.only(left: 20,right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                  Center(
                    child: Text("Enter your email and we will send you a link to\n reset you password",
                    textAlign: TextAlign.center,
                     style: TextStyle(fontSize: 14,color: const Color.fromARGB(255, 107, 104, 104)),
                    ),
                  ),
            
                  SizedBox(height: 20),

                    //Email label and input
                   Text("Email Address",style: TextStyle(fontSize: 15,color: Colors.black),),

                   SizedBox(height: 7),

                    TextFormField(
                      controller: emailController,
                  decoration: InputDecoration(
                    hintText: "Enter Email",
                    filled: true,
                    fillColor: const Color.fromARGB(155, 210, 207, 207),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),

                Spacer(),   //column k andar sari widget individually h isiliye spacer use ho jara h.(bottom krde button ko)

               // 🔹 Bottom Button
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange[500],
                        ),
                    onPressed: () {
                      final email=emailController.text;
                     if(email.isNotEmpty){
                          //  Trigger event
                          context.read<ForgotBloc>().add(
                            SendEmailBtnPressed(email: email)
                          );
                     }else{
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("Please Enter an email")),
                      );
                     }
                    },
                    child: state is ForgotLoadingState ? CircularProgressIndicator(color: Colors.blue) :Text(
                      "Send Link to email",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ),

                SizedBox(height: 25),

                 
              ],
            ),
          ),
        );
          },
          )
      ),
    );
  }
}