import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dating_app/features/login_module/model/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/rendering.dart';

class LoginRepo {
   // FirebaseAuth ka instance bana ke store kiya
   final FirebaseAuth _auth=FirebaseAuth.instance;

    // Firestore ka instance bana ke store kiya
    final FirebaseFirestore _firebase=FirebaseFirestore.instance;

    // Function: Login with email/password
    Future<User?>loginWithEmail(String email,String password)async{
              try{
                // Firebase Auth se login karne ki koshish
               UserCredential userCredential= await _auth.signInWithEmailAndPassword(
                  email: email, 
                  password: password
                  );

                 // Agar successful login ho jaye, user return karo
                 return userCredential.user;
              }catch(e){
                // Agar koi error aaye to console pe print karo aur null return karo
                debugPrint("Login error:$e");
                return null;
              }
    }


    // Function: Get user data from Firestore using UID
    Future <UserModel?>getUserData(String uid)async{
          try{
             // 1. Get current Firebase user
             User? user=_auth.currentUser;   //yha hme current user mila 

             if(user !=null){
              // 2. Use that user's UID to fetch data from Firestore
              DocumentSnapshot snapshot= await _firebase.collection("users").doc(user.uid).get();

                // 3. If document exists, convert it into UserModel
                if(snapshot.exists){
                 // 4. Extract only selected fields
                final data= snapshot.data() as Map<String,dynamic>;

                   // 5. Create and return UserModel using only required fields
                   return UserModel(
                    name:data['name'],
                    age: data["age"],
                    bio: data["bio"],
                    address: data["address"],
                    hobbies: List<String>.from(data["hobbies"] ?? []),
                   );
                }
             }
             return null; // If user is null or document doesn't exist
          }catch(e){
            debugPrint("Error fetching user data: $e");
            return null;
          }
         
    }

}



/*
snapshot.data() se humein poora document ka data milta hai jo Firestore se aaya hai.

Lekin Firestore ka data ek Map ke format mein hota hai (Map<String, dynamic>).

Toh humne usko Dart mein explicitly convert (cast) kar diya Map<String, dynamic> mein using as.


*/
