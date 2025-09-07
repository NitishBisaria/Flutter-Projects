import 'package:firebase_auth/firebase_auth.dart';


class ForgotPasswordRepo {
  final FirebaseAuth _auth =FirebaseAuth.instance;

     // Ye function email par password reset link bhejta hai
     Future<void> sendResetEmail({required String email})async{
          try{
               // Firebase ka method jo reset email bhejta hai
               await _auth.sendPasswordResetEmail(email: email);
          } on FirebaseAuthException catch(e){
             // Agar Firebase related koi error aayi to yahan handle hoga
             throw Exception(e.message);
          }catch (e){
             // Agar koi aur unknown error aayi to yahan handle hogi
             throw Exception("An unknow error occured.Please try again");
          }
     }
  }