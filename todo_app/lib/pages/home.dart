import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:random_string/random_string.dart';
import 'package:todo_app/service/database.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  TextEditingController todoController=TextEditingController();

  bool today=true;
  bool tomorrow=false;
  bool nextweek=false;
 
 //for checkboxes
  bool suggest=false;
  Stream<QuerySnapshot>? todoStream;

  getontheload()async{
    todoStream=await DatabaseMethods().getalltheWork(today? "Today" :tomorrow? "Tomorrow" : "Next Week");
    setState(() {
      
    });
  }

  @override
  void initState() {
    getontheload();
    super.initState();
  }

  Widget allWork(){
    return StreamBuilder(
      stream: todoStream,
      builder: (context,AsyncSnapshot snapshot){
        return snapshot.hasData ? ListView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          itemCount: snapshot.data.docs.length,
          itemBuilder: (context,index){
          DocumentSnapshot ds=snapshot.data.docs[index];
          return  CheckboxListTile(
                activeColor: Color(0xFF279cfb),    //checkbox inside color.
                title: Text(ds["Work"],style: TextStyle(color:Colors.white,fontSize: 22.0,fontWeight: FontWeight.w400),),
                value:ds["Yes"], 
                onChanged: (newValue)async{
                  await DatabaseMethods().updateifTicked(ds["id"], today? "Today" : tomorrow? "Tomorrow" : "Next Week");
                  setState(() {
                   
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
                );
        })
        :
        CircularProgressIndicator();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton:FloatingActionButton(
        onPressed: () {
          openBox();
        },
        child: Icon(Icons.add,color:Color(0xFF249fff),size: 30.0),
      ) ,
      body: Container(
          padding: EdgeInsets.only(top: 90.0,left: 30.0),
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
            gradient: LinearGradient(colors:[Color(0xFF232FDA2),Color(0xFF13D8CA),Color(0xFF09adfe)],begin: Alignment.topLeft,end: Alignment.bottomRight)
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("HELLO\nNITISH",style: TextStyle(color: Colors.white,fontSize: 30.0,fontWeight: FontWeight.bold)),
              SizedBox(height:10.0),
              Text("Good Morning",style: TextStyle(color: Colors.white,fontSize: 20.0,fontWeight: FontWeight.w400)),
              SizedBox(height: 10.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                 today? Material(
                    elevation:5.0,
                     borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal:20.0,vertical:5.0),
                      decoration: BoxDecoration(
                        color: Color(0xFF3dffe3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text("Today",style: TextStyle(color: Colors.white,fontSize: 20.0,fontWeight: FontWeight.bold),),
                    ),
                  ):
                   GestureDetector(
                    onTap: ()async{
                      today=true;
                      tomorrow=false;
                      nextweek=false;
                      await getontheload();
                      setState(() {
                        
                      });
                    },
                    child: Text("Today",style: TextStyle(color: Colors.white,fontSize: 20.0,fontWeight: FontWeight.bold),)),

                 tomorrow ? Material(
                    elevation:5.0,
                     borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal:20.0,vertical:5.0),
                      decoration: BoxDecoration(
                        color: Color(0xFF3dffe3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text("Tomorrow",style: TextStyle(color: Colors.white,fontSize: 20.0,fontWeight: FontWeight.bold),),
                    ),
                  ):
                   GestureDetector(
                    onTap: ()async{
                      today=false;
                      tomorrow=true;
                      nextweek=false;
                      await getontheload();
                      setState(() {
                        
                      });
                    },
                    child: Text("Tomorrow",style: TextStyle(color: Colors.white,fontSize: 20.0,fontWeight: FontWeight.bold),)),

                 nextweek ? Material(
                    elevation:5.0,
                     borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal:20.0,vertical:5.0),
                      decoration: BoxDecoration(
                        color: Color(0xFF3dffe3),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text("Next Week",style: TextStyle(color: Colors.white,fontSize: 20.0,fontWeight: FontWeight.bold),),
                    ),
                  ):
                   GestureDetector(
                    onTap: ()async{
                      today=false;
                      tomorrow=false;
                      nextweek=true;
                      await getontheload();
                      setState(() {
                        
                      });
                    },
                    child: Text("Next Week",style: TextStyle(color: Colors.white,fontSize: 20.0,fontWeight: FontWeight.bold),)),
                ],
              ),
              
              SizedBox(height: 20.0),

              allWork(),
            ],
          ),
        ),
      
    );
  }
  Future openBox()=> showDialog(context: context, builder: (context)=>AlertDialog(
    content:SingleChildScrollView(
      child: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Icon(Icons.cancel),
                  ),
                   SizedBox(width: 30.0),
              Text("Add the Work ToDO",style: TextStyle(color: Color(0xFF008080),fontWeight: FontWeight.bold),)
              ],
            ),
             SizedBox(height: 20.0),
             Text("Add Text"),
             SizedBox(height: 10.0),

             Container(
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              decoration:BoxDecoration(
                border: Border.all(
                  color: Colors.black38,width: 2.0,
                ),
                borderRadius: BorderRadius.circular(10.0)
              ) ,
              child: TextField(
                controller: todoController,
                decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Enter Text"
                ),
              ),
             ),

             SizedBox(height: 20.0),

             GestureDetector(
              onTap: (){
                String id=randomAlphaNumeric(10);
                Map<String,dynamic> userTodo={
                  "Work":todoController.text,
                  "id":id,
                  "Yes":false,
                };
                today? DatabaseMethods().addTodayWork(userTodo, id)    //if today is true then we will pass the databasemethods to add todaywork so the data will be directly added to today collection here.
                :tomorrow ? DatabaseMethods().addTomorrowWork(userTodo, id)
                : DatabaseMethods().addNextWeekWork(userTodo, id);
                
                Navigator.pop(context);
              },
               child: Center(
                 child: Container(
                    alignment: Alignment.center,
                    width: 100,
                    padding: EdgeInsets.all(5.0),
                    decoration: BoxDecoration(
                      color: Color(0xFF008080),
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Text("Add",style: TextStyle(color: Colors.white)),
                   ),
               ),
             ),
             
          ],
        ),
      ),
    ) ,
  ));
}