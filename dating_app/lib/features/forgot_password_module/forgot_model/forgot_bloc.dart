import 'package:dating_app/features/forgot_password_module/forgot_model/forgot_event.dart';
import 'package:dating_app/features/forgot_password_module/forgot_model/forgot_state.dart';
import 'package:dating_app/features/repositories/forgot_password_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ForgotBloc extends Bloc<ForgotEvent,ForgotState> {
  final ForgotPasswordRepo forgotPasswordRepo;

  ForgotBloc({required this.forgotPasswordRepo}):super(ForgotInitialState()){

      // Event listener
      on<SendEmailBtnPressed>((event,emit)async{
        emit(ForgotLoadingState());   // show loading

        try{
          // Firebase repo call
          await forgotPasswordRepo.sendResetEmail(email: event.email);

            // Success state
            emit(ForgotSuccessState());
        }catch(e){
            // Failure/Error state
          emit(ForgotFailureState(errorMsg: e.toString()));
        }
      });
  }
  
}