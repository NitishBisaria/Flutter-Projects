import 'package:equatable/equatable.dart';

abstract class ForgotState extends Equatable {
  
  @override  
  List<Object?> get props=>[];
}

class ForgotInitialState extends ForgotState{
@override  
  List<Object?> get props=>[];
}

class ForgotLoadingState extends ForgotState{
@override  
  List<Object?> get props=>[];
}

class ForgotSuccessState extends ForgotState{
@override  
  List<Object?> get props=>[];
}

class ForgotFailureState extends ForgotState{
  final String errorMsg;

  ForgotFailureState({required this.errorMsg});

  @override
  List<Object?> get props=> [errorMsg];
}