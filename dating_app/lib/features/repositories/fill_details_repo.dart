// FillDetailsRepo naam ka class bana rahe hain jo data Firestore mein update karega
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


class FillDetailsRepo {
   // FirebaseAuth ka instance bana ke store kiya
   final FirebaseAuth _auth =FirebaseAuth.instance;

   // Firestore ka instance bana ke store kiya
   final FirebaseFirestore _firestore =FirebaseFirestore.instance;

    // Ye function user ka address, bio, aur hobbies update karega
    Future<void>updateUserDetails({required String address,required String bio,required List<String> hobbies})async{
         // Logged in user ka UID nikal rahe hai
         final uid=_auth.currentUser?.uid;

         // Agar user login nahi hai to error throw karo
         if(uid==null){
          throw Exception("User not logged in");
         }

         try{
          // 'users' collection me us UID wale document ko update karo
          await _firestore.collection("users").doc(uid).update({
            "address":address,
            "bio":bio,
            "hobbies":hobbies,
          });
         }catch(e){
           // Agar kuch bhi error aaye to error throw karo
           throw Exception("Error updating details: $e");
         }
    }
}