import 'package:dating_app/features/create_module/create_acount_model/create_model/create_account.dart';
import 'package:dating_app/features/fill_details_module/fill_model/fill_bloc.dart';
import 'package:dating_app/features/fill_details_module/fill_model/fill_event.dart';
import 'package:dating_app/features/fill_details_module/fill_model/fill_state.dart';
import 'package:dating_app/features/login_module/views/loginscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class Fillscreen extends StatefulWidget {
  const Fillscreen({super.key});

  @override
  State<Fillscreen> createState() => _FillscreenState();
}

class _FillscreenState extends State<Fillscreen> {
  String? _selectedOption;   //yes or no
   final List<String> _hobbies=["Reading","Travelling","Gaming","Cooking","Music","Sports","Dancing","Photography","Hiking","Singing","Yoga","Fishing" ,"Coding","Camping","Painting","Writing"];
   final List<String> _selectedHobbies=[];

   TextEditingController addressController=TextEditingController();
   TextEditingController bioController=TextEditingController();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: IconButton(
            onPressed: (){
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>CreateAccount()));
            },
            icon: Icon(Icons.arrow_back,size: 27),
          ),
          title: Text("Fill Your Details",style: TextStyle(fontSize: 19,color: Colors.black,fontWeight: FontWeight.bold),),
        ),

        body: BlocConsumer<FillBloc,FillState>(
          listener: (context,state){
             // Agar state success hai to screen badal do
             if(state is FillDetailsSuccess){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Details Saved Successfully")),
              );

              // Yahan screen change karo
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Loginscreen()));
             }else if(state is FillDetailsFailure){
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMsg)),
              );
             }
          },

          builder: (context, state) {
            return SingleChildScrollView(
              child: Column(
                        children: [
                         Center(
               child: Text("Find your Details so that someone\n finds you easily.",
               textAlign: TextAlign.center,
               style: TextStyle(fontSize: 15,color: const Color.fromARGB(255, 107, 104, 104)),),
                         ),
              
                         SizedBox(height: 10),
              
                         Container(
              padding: EdgeInsets.only(left: 20,right: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Address",style: TextStyle(fontSize: 15,color: Colors.black)),
                  TextFormField(
                    controller: addressController,
                    decoration: InputDecoration(
                      hintText: "Enter here",
                      filled: true,
                      fillColor: const Color.fromARGB(155, 210, 207, 207),
                      border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                      ),
                    ),
                  ),
              
                  SizedBox(height: 10),
              
                  Text("Do you want to provide any dating service?",style: TextStyle(fontSize: 15,color: Colors.black)),
                  Row(
                    children: [
                      Radio(
                        activeColor: Colors.orange,
                        value: "Yes", groupValue: _selectedOption, onChanged: (value){
                        setState(() {
                          _selectedOption=value;
                        });
                      }),
                      Text("Yes"),
                      SizedBox(width: 20),
                      Radio(
                        activeColor: Colors.orange,
                        value: "No", groupValue: _selectedOption, onChanged: (value){
                        setState(() {
                          _selectedOption=value;
                        });
                      }),
                      Text("No"),
                    ],
                  ),
                 
                  Text("Bio",style: TextStyle(fontSize: 15,color: Colors.black)),
                  Container(
                    height: 70,
                    width: 312,
                    
                    child: TextFormField(
                      controller: bioController,
                      maxLines: null,
                      expands: true,
                      decoration: InputDecoration(
                       hintText: "Enter here",
                      filled: true,
                      fillColor: const Color.fromARGB(155, 210, 207, 207),
                      border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                      ),
                      ),
                    ),
                  ),
              
                  SizedBox(height: 20),
              
                  Text("What's your Hobbies?",style: TextStyle(fontSize: 16,color: Colors.black)),
                  SizedBox(height: 10),
              
                  // Wrap widget ka use ho raha hai taaki hobbies wrap ho jayein multiple lines me agar jagah kam ho
                  Wrap(
                    spacing: 8.0,          // Horizontal space between hobby containers
                    runSpacing: 8.0,        // Vertical space between lines (wrap hone ke baad)
                        // _hobbies list ke har hobby ke liye ek container banega
                        children: _hobbies.map((hobby){
              
                          final isSelected=_selectedHobbies.contains(hobby);
              
                          // GestureDetector ka use kiya gaya hai taaki tap karne par action le sake
                          return GestureDetector(
                            onTap: (){
                              setState(() {
                                 // Agar already selected hai to remove kar do
                                 if(isSelected){
                                  _selectedHobbies.remove(hobby);
                                 }
                                  // Nahi selected hai to add kar do
                                  else{
                                    _selectedHobbies.add(hobby);
                                  }
                              });
                            },
              
                             // Ye hobby ko ek styled container ke andar dikhata hai
                             child: Container(
                              padding: EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                              decoration: BoxDecoration(
                                color: isSelected 
                                ? Colors.orange  // agar selected hai to blue background
                                : Colors.white,    // warna light grey
                                borderRadius: BorderRadius.circular(20),     // circular edges for pill-like look
              
                                border: Border.all(
                                  color:isSelected 
                                  ? Colors.black
                                  :Colors.black
                                ),
                              ),
              
                              child: Text(hobby,
                              style: TextStyle(color: isSelected ? Colors.white : Colors.black),
                              ),
                             ),
                          );
                        }).toList(),               // map se list banayi gayi hai jitni hobbies utne widgets
              
                  ),
              
                  SizedBox(height: 15),
              
                  SizedBox(
                   width: double.infinity,
                   height: 50,
                   child: ElevatedButton(
                     style: ElevatedButton.styleFrom(
                       backgroundColor: Colors.orange[500]
                     ),
                     onPressed: (){
                      // On press, dispatch the event with all form data
                      context.read<FillBloc>().add(
                        NextBtnPressed(
                          address: addressController.text, 
                          bio: bioController.text, 
                          hobbies: _selectedHobbies,
                          ),
                      );
                     }, 
                     child: state is FillDetailsLoading ? CircularProgressIndicator(color: Colors.blue,strokeWidth: 2,) : Text("Next",style: TextStyle(color: Colors.white,fontSize: 16),)
                     ),
                 )
                ],
              ),
                         )
                        ],
                      ),
            );
          },
          )
      ),
    );
  }
}




/*
.map((hobby) { ... }) ka kya matlab hai?
.map() ek Dart function hai jo List ke har element par operation karta hai.

Yaha hobby ek temporary variable hai jo list ke har element ko represent karta hai ek ek karke.

Tum har hobby (jaise "Reading") pe operation kar rahe ho — usko ek Widget (Container with Text) me convert kar rahe ho.

.toList() ka matlab?
.map() sirf ek Iterable return karta hai — Wrap widget ko List<Widget> chahiye hoti hai.

To hum .toList() lagake us Iterable ko proper List<Widget> me convert kar dete hain.
*/