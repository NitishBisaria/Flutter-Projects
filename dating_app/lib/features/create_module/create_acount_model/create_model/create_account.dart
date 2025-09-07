import 'package:dating_app/features/create_module/create_acount_model/create_bloc.dart';
import 'package:dating_app/features/create_module/create_acount_model/create_event.dart';
import 'package:dating_app/features/create_module/create_acount_model/create_state.dart';
import 'package:dating_app/features/login_module/views/loginscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CreateAccount extends StatefulWidget {
  const CreateAccount({super.key});

  @override
  State<CreateAccount> createState() => _CreateAccountState();
}

class _CreateAccountState extends State<CreateAccount> {
  String? selectedGender;
  String? selectedAge;

  TextEditingController nameController=TextEditingController();
  TextEditingController phonenumberController=TextEditingController();
  TextEditingController emailController=TextEditingController();
  TextEditingController passwordController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          title:Padding(
            padding: EdgeInsetsGeometry.only(top: 15),
            child: Row(
              children: [
                FaIcon(FontAwesomeIcons.heartCircleBolt,size: 28,),
                Padding(padding: EdgeInsetsGeometry.only(left: 8)),
                Text("Bume",style: TextStyle(color: Colors.orange[500],fontWeight: FontWeight.w900),)
              ],
            ),
          ),
        ),

        // 🟩 BlocConsumer to listen + rebuild based on BLoC state
        body: BlocConsumer<CreateBloc, CreateState>(
           // 🟩 Listener → runs side-effects like SnackBar, navigation
          listener: (context, state) {
            if(state is CreateAccountSuccess){
               // 🟨 Success → show success message
               ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Account Created Successfully!")),
                );
               // TODO: Navigate to next screen like FillDetailsScreen or HomeScreen(phle Ui bnalu fir yha pe push kraunga fill details pr)
            }else if(state is CreateAccountFailure){
               // 🟥 Failure → show error message
               ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(state.errorMsg)),
               );
            }
          },     //listener block ends

           // 🟩 Builder → rebuild UI when state changes
           builder:(context,state){
            return SafeArea(
          child: Padding(
            padding:EdgeInsetsGeometry.only(left: 20,right: 20,top: 5),
            child: Container(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Go Ahead And",style: TextStyle(color: Colors.black,fontSize: 24,fontWeight: FontWeight.bold),),
                  Text("Setup Your Account",style: TextStyle(color: Colors.orange[500],fontSize: 24,fontWeight: FontWeight.bold),),

                    Expanded(
                      child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 10),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Name",style: TextStyle(fontSize: 16,color: Colors.black),),
                          
                              SizedBox(height: 4),
                          
                              TextFormField(
                                controller: nameController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: const Color.fromARGB(155, 210, 207, 207),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: EdgeInsets.only(left: 8, top: 7,bottom: 20))
                                ),
                                  
                                   SizedBox(height: 12),
                          
                              Text("Phone Number",style: TextStyle(fontSize: 16,color: Colors.black),),
                              SizedBox(height: 4),
                          
                              TextFormField(
                                controller: phonenumberController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: const Color.fromARGB(155, 210, 207, 207),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: EdgeInsets.only(left: 8, top: 7,bottom: 20))
                                ),
                          
                                   SizedBox(height: 12),
                          
                                    Text("Gender",style: TextStyle(fontSize: 16,color: Colors.black),),
                                    SizedBox(height: 4),
                          
                                    //we are using dropdownbuttonformfield for selecting gender
                                   DropdownButtonFormField<String>(     // Ye ek dropdown field banayega jisme user gender select karega
                                    value: selectedGender,    // Pehle se selected value (agar koi hai), yahi dropdown mein dikhegi
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                      filled: true,
                                      fillColor: const Color.fromARGB(155, 210, 207, 207),
                                    ),
                                    items: ['Male', 'Female', 'Other']     // Ye teen options dropdown mein dikhayega
                                        .map((gender) => DropdownMenuItem<String>(    // Har option ke liye ek DropdownMenuItem banega
                                              value: gender,     // Value set karega item ki
                                              child: Text(gender),    // Item ka visible text
                                            ))
                                        .toList(),   // Map se aayi list ko proper dropdown list mein convert kiya
                                    onChanged: (value) {    // Jab user koi option choose kare
                                      setState(() {         // UI update karne ke liye setState call karenge
                                        selectedGender = value;   // selectedGender mein naye value store kar denge
                                      });
                                    },
                                  ),
                                      
                                    SizedBox(height: 12),
                          
                                  Text("Age",style: TextStyle(fontSize: 16,color: Colors.black),),
                          
                                    SizedBox(height: 4),
                          
                                   // DropdownButtonFormfield for age
                                    DropdownButtonFormField<String>(
                                      value: selectedAge,
                                      decoration: InputDecoration(
                                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                      filled: true,
                                      fillColor: const Color.fromARGB(155, 210, 207, 207),
                                      ),
                                      items: List.generate(60, (index)=> "${index + 18} Years").map((age)=>DropdownMenuItem<String>(
                                        value: age,
                                        child: Text(age),
                                        )).toList(),
                          
                                      onChanged: (value) {
                                        setState(() {
                                          selectedAge=value;
                                        });
                                      }
                                      ),
                          
                                        SizedBox(height: 12),
                          
                                         Text("Email",style: TextStyle(fontSize: 16,color: Colors.black),),
                                         
                                         SizedBox(height: 4),
                          
                                        TextFormField(
                                          controller: emailController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: const Color.fromARGB(155, 210, 207, 207),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: EdgeInsets.only(left: 8, top: 7,bottom: 20))
                                ),
                          
                                SizedBox(height: 12),
                          
                                Text("Password",style: TextStyle(fontSize: 16,color: Colors.black),),
                                
                                 TextFormField(
                                  controller: passwordController,
                                decoration: InputDecoration(
                                  filled: true,
                                  fillColor: const Color.fromARGB(155, 210, 207, 207),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: BorderSide.none,
                                  ),
                                  contentPadding: EdgeInsets.only(left: 8, top: 7,bottom: 20))
                                ),
                        
                            ],
                          ),
                        ),
                      ),
                    ),

                      SizedBox(height: 25),
                    Column(
                                  //mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    SizedBox(
                                      width: double.infinity,
                                      height: 50,
                                      child: ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.orange[500]
                                        ),
                                        onPressed: (){
                                          // ❗Validation for Dropdowns
                                          if(selectedGender == null || selectedAge == null){
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(content: Text("Please select gender and age")),
                                            );
                                            return;
                                          }

                                          // ✅ Trigger BLoC Event
                                          context.read<CreateBloc>().add(
                                            CreateAccBtnPressed(
                                              email: emailController.text, 
                                              password: passwordController.text, 
                                              age:  selectedAge!,
                                              gender: selectedGender!, 
                                              name: nameController.text, 
                                              phone: phonenumberController.text,
                                              )
                                          );
                                        }, 
                                        child: (state is CreateAccountLoading) ? CircularProgressIndicator(color: Colors.blue) :Text("Create Account",style: TextStyle(color: Colors.white,fontSize: 16),),
                                        ),
                                    )
                                  ],
                                 ),

                                 SizedBox(height:5),

                                  Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("Already have an account?",style: TextStyle(fontSize: 14),),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=> Loginscreen()));
                                    },
                                    child: Text("Sign in",style: TextStyle(color: Colors.orange[500]),))
                                ],
                              ),
                            

                            SizedBox(height: 20),
                ],
              ),
            ),
            )
          ); 
           }
         
        )
      ),
    );
  }
}



/*
 .map((gender) => DropdownMenuItem<String>(...)) ka matlab hai:

Tu ek list loop kar raha hai — ['Male', 'Female', 'Other'].

Us list ke har item (gender) ko ek DropdownMenuItem<String> mein convert kar raha hai, taki Flutter usse dropdown mein dikha sake.
*/

/*
🔚 Final Samjhauta
🧠 Form se jo bhi tu textcontroller.text se data le raha hai, wo event ke through BLoC ko jaata hai → fir BLoC usse repository.createUser() ko deta hai → aur waha Firebase pe data store hota hai.


*/