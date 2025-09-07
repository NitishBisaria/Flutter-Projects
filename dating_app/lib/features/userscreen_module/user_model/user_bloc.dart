import 'package:dating_app/features/repositories/login_repo.dart';
import 'package:dating_app/features/userscreen_module/user_model/user_event.dart';
import 'package:dating_app/features/userscreen_module/user_model/user_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserBloc extends Bloc<UserEvent,UserState> {
  final LoginRepo loginRepo;   //  Repository se data fetch karne ke liye

  UserBloc({required this.loginRepo}):super(UserInitial()){        // Bloc constructor mein super initial state de rahe hain

    // Jab FetchUserDataEvent trigger hoga, ye function chalega
      on<FetchUserDataEvent>((event,emit)async{
        emit(UserLoading());    //  State -> Loading (UI ko dikhane ke liye)

        try{
           // Firebase se current user ka UID le lo
         final uid= FirebaseAuth.instance.currentUser?.uid;

         if(uid!=null){
             // UID se user data fetch karo repo se
           final user=  await loginRepo.getUserData(event.uid);

          if(user!=null){
            emit(UserLoaded(user: user)) ;    //data mil gya
          }else{
            emit(UserError(errorMsg: "User data not found"));
          }
           
         }else{
          emit(UserError(errorMsg: "user not logged in"));
         }
        
        }catch(e){
          emit(UserError(errorMsg: e.toString()));   // Error handle karo
        }
      });

  }    
  
  
}