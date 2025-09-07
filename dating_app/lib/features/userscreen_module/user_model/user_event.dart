import 'package:equatable/equatable.dart';

abstract class UserEvent extends Equatable {
  UserEvent();

  @override  
  List<Object?> get props=> [];
}

class FetchUserDataEvent extends UserEvent{
final String uid;
FetchUserDataEvent({required this.uid});
  @override  
  List<Object?> get props=>[uid];
}