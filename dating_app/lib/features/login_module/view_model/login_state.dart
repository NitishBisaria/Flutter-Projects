import 'package:equatable/equatable.dart';

abstract class LoginState extends Equatable {
  LoginState();

  @override
  List<Object?> get props =>[];   //// Equatable ko batata hai ki kis basis pe equality check kare. Abhi base class me koi value nahi
}

// 🔹 Ye default state hai jab screen khulti hai ya koi action nahi hua
class LoginInitial extends LoginState{
  @override 
  List<Object?> get props=>[];
}

// 🔄 Ye state tab trigger hoti hai jab login button dabaya gaya ho aur verification chal rahi ho
class LoginLoadingState extends LoginState{
@override 
  List<Object?> get props=>[];
}


// Success state jab email/password sahi ho
// Aur Firestore se user data bhi mil gaya ho
class LoginSuccessState extends LoginState{
  @override 
  List<Object?> get props=>[];
}

// ❌ Jab login fail ho jaye (galat password/email, Firebase error, etc.)
class LoginFailureState extends LoginState{
  final String errorMsg;

    LoginFailureState({required this.errorMsg});

    @override
    List<Object?> get props => [errorMsg];
}