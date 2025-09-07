import 'package:equatable/equatable.dart';

abstract class CreateEvent extends Equatable {
  CreateEvent();

  @override 
  List<Object?> get props=>[];
}

class CreateAccBtnPressed extends CreateEvent{
  final String email;
  final String password;
  final String name;
  final String gender;
  final String age;
  final String phone;

  CreateAccBtnPressed({required this.email,required this.password,required this.age,required this.gender,required this.name,required this.phone});

  List<Object?> get props=>[email,password,name,gender,age,phone];
}