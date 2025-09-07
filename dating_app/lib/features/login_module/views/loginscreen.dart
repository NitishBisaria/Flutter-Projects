import 'package:dating_app/features/create_module/create_acount_model/create_model/create_account.dart';
import 'package:dating_app/features/forgot_password_module/forgot_model/forgot/forgot_screen.dart';
import 'package:dating_app/features/login_module/view_model/login_bloc.dart';
import 'package:dating_app/features/login_module/view_model/login_event.dart';
import 'package:dating_app/features/login_module/view_model/login_state.dart';
import 'package:dating_app/features/userscreen_module/user/user_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';


class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Padding(
            padding: EdgeInsetsGeometry.only(top: 15),
            child: Row(
              children: [
                FaIcon(FontAwesomeIcons.heartCircleBolt,size: 28,),
                Padding(padding: EdgeInsetsGeometry.only(left: 8)),
                Text("Bume",style: TextStyle(color: Colors.orange[500],fontWeight: FontWeight.w900),)
              ],
            ),
          ),
        ),
        body: BlocConsumer<LoginBloc,LoginState>(
          listener: (context,state){
            if(state is LoginSuccessState){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>UserScreen()));
            }else{
              if(state is LoginFailureState){
                  // ❌ Login failed → Show snackbar
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(state.errorMsg)),
                  );
              }
            }
          },

            builder: (context, state){
              return SafeArea(
          child: Padding(padding: EdgeInsetsGeometry.only(left: 20,right: 20,top: 15),
          // ignore: avoid_unnecessary_containers
          child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Welcome Back!",style: TextStyle(color: Colors.black,fontSize: 24,fontWeight: FontWeight.bold),),
                  Text("Lets's Continue",style: TextStyle(color: Colors.orange[500],fontSize: 24,fontWeight: FontWeight.bold),),
          
                  SizedBox(height: 30),
          
                  Expanded(
                    // ignore: avoid_unnecessary_containers
                    child: Container(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Email",style: TextStyle(fontSize: 16,color: Colors.black),),
                              
                          SizedBox(height: 6),
                              
                          TextFormField(
                            controller: emailController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color.fromARGB(155, 210, 207, 207),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: EdgeInsets.only(left: 8, top: 7,bottom: 20))
                            ),
                          
                            SizedBox(height: 18),
                              
                             Text("Password",style: TextStyle(fontSize: 16,color: Colors.black),),
                             SizedBox(height:6),
                              
                          TextFormField(
                            controller: passwordController,
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: const Color.fromARGB(155, 210, 207, 207),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              contentPadding: EdgeInsets.only(left: 8, top: 7,bottom: 20))
                          ),
                              
                          
                             GestureDetector(
                              onTap: (){
                                Navigator.push(context, MaterialPageRoute(builder: (context)=>ForgotScreen()));
                              },
                               child: Padding(
                                padding: EdgeInsets.only(left: 18,top: 5),
                                child: Text("Forgot Password?",style: TextStyle(fontSize: 15,color: Colors.black),)),
                             ),
                              
                          
                               Expanded(
                                 child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    SizedBox(
                                      width: double.infinity,
                                      height: 50,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.orange[500]
                                        ),
                                        onPressed: (){
                                           // 🔥 Trigger LoginButtonPressed event
                                           context.read<LoginBloc>().add(LoginButtonPressed(email: emailController.text, password: passwordController.text));
                                           
                                        }, 
                                        child: (state is LoginLoadingState) ? CircularProgressIndicator(color: Colors.blue,) :Text("Login",style: TextStyle(color: Colors.white,fontSize: 16),)
                                        ),
                                    )
                                  ],
                                 ),
                               ),
                            
                             SizedBox(height: 10),
                               Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Don't have any account?",style: TextStyle(fontSize: 14),),
                                  GestureDetector(
                                    onTap: (){
                                      Navigator.push(context, MaterialPageRoute(builder: (context)=>CreateAccount()));
                                    },
                                    child: Text("Create Account",style: TextStyle(color: Colors.orange[500]),))
                                ],
                              ),
                            
                           SizedBox(height: 25),
                        ],
                      ),
                    ),
                  )
                ],
              ),
          ),),
        );
            },
          )
      ),
    );
  }
}