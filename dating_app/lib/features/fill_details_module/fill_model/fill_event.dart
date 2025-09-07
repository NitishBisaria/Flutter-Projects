import 'package:equatable/equatable.dart';

abstract class FillEvent extends Equatable {
  FillEvent();

  @override
  List<Object?> get props=>[];
}

// Ye event Next button dabane par chalega
class NextBtnPressed extends FillEvent{
  final String address;
  final String bio;
  final List<String> hobbies;

  NextBtnPressed({required this.address,required this.bio,required this.hobbies});
  
  @override
  // TODO: implement props
  List<Object?> get props => [address,bio,hobbies];
}