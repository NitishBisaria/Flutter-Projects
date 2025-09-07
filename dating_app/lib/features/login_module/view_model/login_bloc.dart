
import 'package:dating_app/features/login_module/view_model/login_event.dart';
import 'package:dating_app/features/login_module/view_model/login_state.dart';
import 'package:dating_app/features/repositories/login_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

 class LoginBloc extends Bloc<LoginEvent,LoginState> {
  // Repository ka object banaya taaki uska function use kar sake
  final LoginRepo loginRepo;
   // Constructor start hua
   LoginBloc({required this.loginRepo}):super(LoginInitial()){

    // LoginButtonPressed event pe kya karna hai
    on<LoginButtonPressed>((event,emit)async{
        emit(LoginLoadingState());   // loading state emit karo

        try{
             // 1. Email/password se login karo
            final user=await loginRepo.loginWithEmail( event.email, event.password);   //final user = ...Login hone ke baad agar sab theek raha to Firebase se User object milega.   //Us user object ko user variable mein store kar rahe ho.

            // 2. Agar user mila
            if(user !=null){
                // 3. Firestore se user ka extra data lo
                final userModel= await loginRepo.getUserData(user.uid);   //final userModel = ...Jo bhi user data Firestore se mila, usko UserModel class ke object userModel me store kar diya.

                if(userModel !=null){
                  emit(LoginSuccessState());    // success state
                }else{
                  emit(LoginFailureState(errorMsg: "User data not found in firestore"));
                }
            }else{
              emit(LoginFailureState(errorMsg: "Invalid email or password"));
            }
        }catch(e){
          emit(LoginFailureState(errorMsg: e.toString()));    // error state        }
    }
   });
   }
 }


