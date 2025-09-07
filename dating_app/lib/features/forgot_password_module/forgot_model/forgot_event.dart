import 'package:equatable/equatable.dart';

abstract class ForgotEvent extends Equatable {
  
  @override  
  List<Object?> get props=>[];
}

class SendEmailBtnPressed extends ForgotEvent{
  final String email;

  SendEmailBtnPressed({required this.email});
  
  @override
  // TODO: implement props
  List<Object?> get props => [email];
}