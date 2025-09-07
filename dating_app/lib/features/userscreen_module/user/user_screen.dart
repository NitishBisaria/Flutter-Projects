import 'package:dating_app/features/login_module/model/user_model.dart';
import 'package:dating_app/features/login_module/views/loginscreen.dart';
import 'package:dating_app/features/profile_module/profile/profile_screen.dart';
import 'package:dating_app/features/userscreen_module/user_model/user_bloc.dart';
import 'package:dating_app/features/userscreen_module/user_model/user_event.dart';
import 'package:dating_app/features/userscreen_module/user_model/user_state.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class UserScreen extends StatefulWidget {
  const UserScreen({super.key});

  @override
  State<UserScreen> createState() => _UserScreenState();
}

class _UserScreenState extends State<UserScreen> {
  final GlobalKey<ScaffoldState> scaffoldkey =GlobalKey<ScaffoldState>();   //Ye ek GlobalKey banaya jo Scaffold ka state control karega — isse hum manually drawer open/close kar sakte hain.
  bool showProfile=false;

  @override
  void initState(){    //Ye method Flutter mein tab chalti hai jab widget screen par pehli baar load hoti hai. Isme hum initial setup ya data fetch karte hain.
    super.initState();     //Ye parent class ka initState() method bhi call karta hai, jo zaroori hota hai taaki Flutter ka internal setup sahi se ho.
    final uid=FirebaseAuth.instance.currentUser?.uid;    //Ye FirebaseAuth se currently logged-in user ka object deta hai.
if(uid!=null){
  // Triggering the event when screen loads
    context.read<UserBloc>().add(FetchUserDataEvent(uid:uid));    //Ye ek custom event hai jo tu ne banaya hoga, jiska kaam hai database se user ka data laana. Usme hum uid pass kar rahe hain taaki pata chale kis user ka data fetch karna hai.
} 
    
  }
  @override 
  Widget build(BuildContext context) {
    debugPrint("Mainscreen rendered");
    return 
       Scaffold(
        key: scaffoldkey,   // yaha key set ki gayi
        drawer: Drawer(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              DrawerHeader(

                decoration: BoxDecoration(
                  
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                     FaIcon(FontAwesomeIcons.heartCircleBolt,size: 30,),
                     Padding(padding: EdgeInsets.only(left: 8)),
                     Text("Bume",style: TextStyle(color: Colors.orange[500],fontWeight: FontWeight.w900,fontSize: 30),)
                  ],
                ),
              ),

              
              ListTile(
                leading: Icon(Icons.message),
                title: Text("Messages"),
                subtitle: Text("Check Your Chats"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),

              ListTile(
                leading: Icon(Icons.search_outlined),
                title: Text("Discover"),
                subtitle: Text("Search Profile's Via Name Or Link"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),

              ListTile(
                leading: FaIcon(Icons.event_available),
                title: Text("Availability"),
                subtitle: Text("Manage Your Availability"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),

              ListTile(
                leading: Icon(Icons.settings),
                title: Text("Settings"),
                subtitle: Text("Manage Your All Discovery Settings"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),

              ListTile(
                leading: Icon(Icons.help),
                title: Text("Need Help"),
                subtitle: Text("See FAQ & Contact Support"),
                trailing: Icon(Icons.arrow_forward_ios),
              ),

              GestureDetector(
                onTap: (){
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Loginscreen()));
                },
                child: ListTile(
                  leading: Icon(Icons.logout),
                  title: Text("Sign out"),
                  trailing: Icon(Icons.arrow_forward_ios),
                ),
              ),
            ],
          ),
        ),
        appBar: AppBar(
          backgroundColor: Colors.white,
          centerTitle: true,
          actionsPadding: EdgeInsets.symmetric(horizontal: 16),
          leading:showProfile ? IconButton(onPressed: (){
              setState(() {
                showProfile=false;
              });
          }, icon: Icon(Icons.arrow_back)) 
          : IconButton(onPressed: (){
            scaffoldkey.currentState?.openDrawer();
          }, icon: Icon(Icons.menu)),
           title: Padding(
             padding: const EdgeInsets.only(left: 22),
             child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FaIcon(FontAwesomeIcons.heartCircleBolt,size: 28,),
                Padding(padding: EdgeInsets.only(left: 8)),
                Text("Bume",style: TextStyle(color: Colors.orange[500],fontWeight: FontWeight.w900),)
              ],
             ),
           ),
           actions: [
            IconButton(onPressed: (){
              setState(() {
                showProfile=true;  // Switch to profile UI
              });
            }, icon:  Icon(Icons.person_outlined),),
            Padding(padding: EdgeInsetsGeometry.only(right: 5)),
            Icon(Icons.notifications_outlined)
           ],
        ),
        body: BlocBuilder<UserBloc,UserState>(
          builder: (context,state){
            print(state);
            if(state is UserLoading){
              return Center(child: CircularProgressIndicator(),);
            }else if (state is UserLoaded){
              final UserModel user=state.user;
              
                if(showProfile){
                  return ProfileScreen(user: user);
                }
              return Stack(
          children: [
            //background image
            SizedBox(
                width: double.infinity,
                height: double.infinity,
                child: Image.network(
  'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?auto=format&fit=crop&w=800&q=80',
  fit: BoxFit.cover,
),
            ),

            
                //  Bottom-left corner mein user info
                Positioned(
                  bottom: 20,
                  left: 15,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                     Row(
                      children: [
                        Text(" ${user.name},", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold,color: Colors.white)),
                        Padding(padding: EdgeInsetsGeometry.only(right: 2)),
                        Text(" ${user.age}",style: TextStyle(fontSize: 16, color: Colors.white)),
                      ],
                     ),
                     
                     Text("Hobbies:${user.hobbies?.join(', ')}",style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold,color: Colors.white)),
                     Text("Bio:${user.bio}",style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold,color: Colors.white)),
                      Row(
                        children: [
                          Icon(Icons.location_on_outlined,color: Colors.white,),
                          Text("${user.address}",style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold,color: Colors.white)),
                        ],
                      )
                     
                    ],
                  )
                  ),
            
          ],
        );
            }else if(state is UserError){
              return Center(child: Text("Error:${state.errorMsg}"),);
            }else{
              return SizedBox.shrink();
            }
          }
          )
      );
    
  }
}