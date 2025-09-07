import 'package:dating_app/features/login_module/model/user_model.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatefulWidget {
   final UserModel user;
  const ProfileScreen({required this.user});
 

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String selectedAge;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(padding: EdgeInsets.all(16),
        child: Center(
          child: Column(
            children: [
                Text("Profile"),
                CircleAvatar(radius: 40,backgroundColor: Colors.grey[300],),
                SizedBox(height: 8),
                Text(widget.user.name!),
                SizedBox(height: 8),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.orange[500],
                    side: BorderSide(color: Colors.orange),
                  ),
                onPressed: (){}, 
                label: Text("Share Profile"),
                icon:Icon(Icons.person_2) ,
                )
            ],
          ),
        ),
        ),
      ),
    );
  }
}