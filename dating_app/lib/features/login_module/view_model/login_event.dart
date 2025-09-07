// ignore_for_file: prefer_const_constructors_in_immutables

import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  //constructor
   LoginEvent();

  @override
  List<Object?> get props => [];
}

class LoginButtonPressed extends LoginEvent{
   final String email;
   final String password;

   LoginButtonPressed({required this.email,required this.password});


  @override
  // TODO: implement props
  List<Object?> get props => [email,password];
  }
