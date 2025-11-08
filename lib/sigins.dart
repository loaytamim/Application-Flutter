
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:myproject/loginscren.dart';
class SignUpPage extends StatefulWidget { const SignUpPage({super.key});
  @override
  State<SignUpPage> createState() => _SignUpPageState();
} class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String? userType;
  @override
  Widget build(BuildContext context)
  { return Scaffold(
    body: SingleChildScrollView(
    child: Column( children: [
      Container(
    decoration: const BoxDecoration( image:
    DecorationImage(image: AssetImage("assete/imag/kk.jpg"),
        fit: BoxFit.cover)
    ),
     child: Container(
 margin: EdgeInsets.only(top: 180),
 decoration: BoxDecoration(
  color: Colors.white,
borderRadius: BorderRadius.only(topRight: Radius.circular(50)
 ,topLeft: Radius.circular(50)
      ),
      ),
       child: Padding(
         padding: const EdgeInsets.all(20),
         child: Form( key: _formKey,
      child: Column( children:
      [
      Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 10),
          child: Text("Get Started",style: TextStyle(fontSize: 30,
  fontWeight: FontWeight.bold,
  color:Colors.indigo ),),
        ),
      ),
          SizedBox(height: 15),
          TextFormField( controller: nameController,
      decoration: const InputDecoration( labelText: 'Full Name',
          prefixIcon: Icon(Icons.person_outline), ),
      validator: (value) => value!.isEmpty ? 'Enter your full name' : null, ),
         SizedBox(height: 15),
      TextFormField( controller: emailController,
      decoration: const InputDecoration( labelText: 'Email',
          prefixIcon: Icon(Icons.email_outlined), ),
      validator: (value) { if (value == null || value.isEmpty) {
          return 'Enter your email'; }
      else if (!value.contains('@'))
      {
          return 'Invalid email format'; }
      return null;
      }, ),
         SizedBox(height: 15),
      TextFormField( controller: passwordController, obscureText: true,
      decoration: const InputDecoration( labelText: 'Password',
          prefixIcon: Icon(Icons.lock_outline), ),
      validator: (value) { if (value == null || value.isEmpty) {
          return 'Enter your password'; }
      else if (value.length < 6) {
          return 'Password must be at least 6 characters'; }
      return null;
      }, ),
      SizedBox(height: 15),
      DropdownButtonFormField<String>( value: userType,
          hint:  Text('Select User Type'),
      items:  const [
         DropdownMenuItem( value: "volunteer", child: Text("volunteer")),
      DropdownMenuItem( value: "Organization", child: Text("Organization"),
      )], onChanged: (value)
          { setState(()
          { userType = value; }); },
      validator: (value) => value == null ?
      'Please select a user type' : null,
      decoration: const InputDecoration(
        border: OutlineInputBorder(
          ),
          prefixIcon: Icon(Icons.people_outline), ),),
    SizedBox(height: 25),
   ElevatedButton(
  style: ElevatedButton.styleFrom(
  backgroundColor: Colors.indigo,minimumSize: Size(double.infinity, 50)
  ),
  onPressed: (){
    if (
    _formKey.currentState!.validate());},
      child: const Text( "Sign Up", style: TextStyle( color: Colors.white,
          fontSize: 18,
      fontWeight: FontWeight.bold,
      ), ), ),
      SizedBox(height: 15),
      Row( mainAxisAlignment: MainAxisAlignment.center
 , children: [  Text("Already have an account? "), GestureDetector( onTap: () {
           }, child: TextButton(
            onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder:(context)=> const LoginScreen()));
            },
             child:  const Text( "login in",
               style: TextStyle( color: Color(0xFF4E63D9),
              fontWeight: FontWeight.bold, )
              , ),
           )
            , ),
          ], ),
      ], ), ),
       ),
      ), )]
      , ),
    ),
  );
  }
}
