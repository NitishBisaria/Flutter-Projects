import 'package:dating_app/features/create_module/create_acount_model/create_event.dart';
import 'package:dating_app/features/create_module/create_acount_model/create_state.dart';
import 'package:dating_app/features/repositories/create_account_repo.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CreateBloc extends Bloc<CreateEvent,CreateState>{      // BLoC class banayi h jo Event aur State pe kaam karegi
  final CreateAccountRepo createAccountRepo;     //repo file access kradi yhe pe aur is variable mein save kradi.    //Repository ka object jisse Firebase ka kaam hoga
  CreateBloc({required this.createAccountRepo}):super(CreateAccountInitial()){        //// Constructor me initial state di: CreateAccountInitial()
    
    // event listener set kiya,  // Event listener: jab CreateAccountButtonPressed event fire hoga
    on<CreateAccBtnPressed>((event,emit)async{

       // UI me loading dikhane ke liye state change kar rahe
       emit(CreateAccountLoading());

       try{
           // Repository ka createUser method call kar rahe
           // Yahan Firebase Authentication + Firestore dono ka kaam hoga
           //ye line ka simple matlab ye hai ki jab user "Create Account" button dabata hai, tab ye line Firebase me ek naya user create karne ke liye call hoti hai, jismein uske sare details bheje jaate hain jo user ne form me bhare hote hain.
           /*
           event.name, event.email, etc.:
Ye sab values us event (yaani CreateAccountButtonPressed) ke sath aayi thi.

Yani user ne jo form me input diya tha, woh sab is event me tha → aur ab createUser() me bhej rahe hain.
           */
           await createAccountRepo.createUser(
            email:event.email,
            password:event.password,
            name:event.name,
            age:event.age,
            gender:event.gender,
            phone:event.phone);

            // Agar try block kaamyaab raha to success state emit krdiya
            emit(CreateAccountSuccess());
       }
       //Ye sirf Firebase ke login/signup errors ko catch karega.   //Jaise: weak password, invalid email, email already in use.
      on FirebaseAuthException catch(e){    //FirebaseAuthException: tab throw hota hai jab createUserWithEmailAndPassword fail hota hai (jaise invalid email, weak password, email already used).
        emit(CreateAccountFailure(errorMsg: e.message ?? "Firebase auth error"));    //e.message: Firebase ke error messages ko catch karta hai (jaise "The email address is already in use").     //??: fallback operator — agar e.message null ho to dusra string use karega.
      } 
      //Ye baaki sabhi general errors ke liye hai — agar koi aur error aaya (jaise null value, internet fail, repo crash).   //Isko fallback ke liye lagaya gaya hai.
      catch (e){
        debugPrint("Unexpected Error:$e");
        emit (CreateAccountFailure(errorMsg: "An unexpected error occured"));
      }
    });
      
}
      


}    