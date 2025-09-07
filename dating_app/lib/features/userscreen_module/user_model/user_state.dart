import 'package:dating_app/features/login_module/model/user_model.dart';
import 'package:equatable/equatable.dart';

abstract class UserState extends Equatable {
  UserState();

  @override  
  List<Object?> get props=> [];
}

// Jab koi data load nahi hua ho (initial screen state)
class UserInitial extends UserState{
       @override  
  List<Object?> get props=> [];
}

//  Jab data load ho raha ho (loading indicator dikhana ho)
class UserLoading extends UserState{
 @override  
  List<Object?> get props=> [];
}

//  Jab data successfully load ho jaye (Firestore se data mil gaya ho)
class UserLoaded extends UserState{
final UserModel user;      //  Loaded user data store kar rahe hain

UserLoaded({required this.user});

@override  
  List<Object?> get props=> [user];
}

//  Jab koi error aaye data load karte waqt (e.g., Firestore error)
class UserError extends UserState{
  final String errorMsg;          // Error message ko store karte hain

  UserError({required this.errorMsg});

  @override 
  List<Object?> get props=>[errorMsg];
}