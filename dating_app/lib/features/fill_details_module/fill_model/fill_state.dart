import 'package:equatable/equatable.dart';

abstract class FillState extends Equatable {
  @override 
  List<Object?> get props=>[];
}

// ✅ Initial state
class FillDetailsInitial extends FillState{
   @override 
   List<Object?> get props=> [];
}

// 🔄 Loading state jab Firestore pe data bhej rahe ho
class FillDetailsLoading extends FillState{
  @override  
  List<Object?> get props=> [];
}

// ✅ Success state jab data save ho jaye
class FillDetailsSuccess extends FillState{
  List<Object?> get props=> [];
}

// ❌ Failure state agar error aaye
class FillDetailsFailure extends FillState{
   final String errorMsg;

    FillDetailsFailure({required this.errorMsg});

    @override 
    List<Object?> get props => [errorMsg];
}