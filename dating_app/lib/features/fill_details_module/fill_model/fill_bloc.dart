import 'package:dating_app/features/fill_details_module/fill_model/fill_event.dart';
import 'package:dating_app/features/fill_details_module/fill_model/fill_state.dart';
import 'package:dating_app/features/repositories/fill_details_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Bloc class banayi jo FillDetailsEvent ko handle karega aur FillDetailsState ko emit karega
class FillBloc extends Bloc <NextBtnPressed,FillState>{
    // Repository ka object banaya taaki uska function use kar sake
    final FillDetailsRepo repo;
     // Constructor start hua
  FillBloc({required this.repo}):super(FillDetailsInitial()){

    // Jab NextBtnPressed event trigger ho (Next button tap hone par)
    on<NextBtnPressed>((event,emit)async{

         // UI ko bata rahe ki ab loading shuru ho gayi hai
         emit(FillDetailsLoading());

         try{
          // Repository ke function ko call kar rahe jisme Firestore mein data update hota hai
          await repo.updateUserDetails(
            address: event.address,       // User ka address
            bio: event.bio,               // User ka address
            hobbies: event.hobbies,       // User ke selected hobbies
            );

             // Agar sab kuch sahi se ho gaya to success state emit kar rahe
             emit(FillDetailsSuccess());
         }catch(e){
           // Agar koi error aayi to failure state emit kar rahe with error message
           emit(FillDetailsFailure(errorMsg: e.toString()));
         }
    });
  }
   
   
}