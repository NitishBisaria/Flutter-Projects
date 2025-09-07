import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class CreateAccountRepo {
  final FirebaseAuth _auth= FirebaseAuth.instance;     // Instance of FirebaseAuth to create/sign in user
  final FirebaseFirestore _firestore= FirebaseFirestore.instance;  // Instance of Firestore to save user data in database

  // Function to create user with email & password and save extra data in Firestore
 Future<void> createUser({required String email,required String password,required String name,required String age,required String gender,required String phone})async{
      try{
          // Step 1: Create user in Firebase Auth
         UserCredential userCredential= await _auth.createUserWithEmailAndPassword(email: email, password: password);   //is method ke through jaisi create krayngey vsi hme ek usercredential object milega jisme user ka email pw aur baaki kch alg data(jaise uid) hota h (firestore vala nhi baaki koi aur).

         // Step 2: FirebaseAuth se naya user ka UID liya (ye unique hota hai)
       String uid = userCredential.user!.uid;  //(! iska mtlb user null nhi hoga aagey bdho aur uski uid use krlo).

          // Step 3: Firestore ke 'users' collection me ek document create kiya UID ke naam se
          await _firestore.collection("users").doc(uid).set({    //yha collection bnaya users naam se firestore mein aur doc bnaya user ke uid naam se jisse match ho user aur fir data set krdia map<string,dynamic> form mein.
                "uid":uid,       // 🔐 Important for identifying the user later
                "email":email,
                "name":name,
                "gender":gender,
                "phone":phone,
                "age":age,
                
          });

          }

           // Agar FirebaseAuth se koi specific error aaye (jaise email already in use)
           on FirebaseAuthException catch(e){
            throw Exception(e.message);    // Error throw kar diya with message
           }

           // Agar koi general error aaye
          catch(e){
                throw Exception("Something went wrong:$e");   // General error throw kiya

      }
 }
}



/*
Steps:-
✅ 1	Firebase Auth se email-password se user banaya
✅ 2	Uska UID nikala
✅ 3	Firestore me users collection me uska data save kiya
*/