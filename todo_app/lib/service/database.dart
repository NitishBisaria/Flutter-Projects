import 'package:cloud_firestore/cloud_firestore.dart';


class DatabaseMethods{
  Future addTodayWork(Map<String,dynamic> userTodayMap, String id)async{
    return await FirebaseFirestore.instance
    .collection("Today")
    .doc(id)
    .set(userTodayMap);    //here we will set the data in userTodayMap for todays work.
  }

  Future addTomorrowWork(Map<String,dynamic> userTodayMap, String id)async{
    return await FirebaseFirestore.instance
    .collection("Tomorrow")
    .doc(id)
    .set(userTodayMap);    //here we will set the data in userTodayMap for todays work.
  }

  Future addNextWeekWork(Map<String,dynamic> userTodayMap, String id)async{
    return await FirebaseFirestore.instance
    .collection("Next Week")
    .doc(id)
    .set(userTodayMap);    //here we will set the data in userTodayMap for todays work.
  }

  Future<Stream<QuerySnapshot>> getalltheWork(String day)async{
    return await FirebaseFirestore.instance.collection(day).snapshots();
  }

  //for checkbox update
  updateifTicked(String id,String day)async{
    return await FirebaseFirestore.instance.collection(day).doc(id).update({"Yes" :true});
  }
  
}