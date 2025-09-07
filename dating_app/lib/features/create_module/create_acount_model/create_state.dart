import 'package:equatable/equatable.dart';

abstract class CreateState extends Equatable{}

class CreateAccountInitial extends CreateState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
  
}

class CreateAccountLoading extends CreateState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
  
}

class CreateAccountSuccess extends CreateState{        //ye khali h kuki create Ui mein koi data fetch ni krana h hme bs store krana h ,fetch aur show signin k bd nyi file mein krayngey.
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class CreateAccountFailure extends CreateState{
  final String errorMsg;

  CreateAccountFailure({required this.errorMsg});
  
  @override
  // TODO: implement props
  List<Object?> get props => [errorMsg];

}