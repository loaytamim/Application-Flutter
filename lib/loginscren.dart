 import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:myproject/sigins.dart';
class LoginScreen extends StatefulWidget
{ const LoginScreen({super.key});
  @override
  State createState() => _LoginScreenState(); } class _LoginScreenState extends State
{ final _formKey = GlobalKey<FormState>();
  String ? usertype;
  String ? colord;
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
 @override
Widget build(BuildContext context) {
 return Scaffold(
   body: SingleChildScrollView(
     child: Container(
       decoration: BoxDecoration(
         image: DecorationImage(image: AssetImage("assete/imag/kk.jpg"),
         fit: BoxFit.cover)
       ),
       child: Container(
           margin:EdgeInsets.only(top: 180),
         decoration: BoxDecoration(
         color: Colors.white,
         borderRadius: BorderRadius.only(topLeft:Radius.circular(50),
         topRight: Radius.circular(50)),
       ),
         child: Padding( padding:
const EdgeInsets.all(20),
           child: Form(
key: _formKey,
     child: Column(
 crossAxisAlignment: CrossAxisAlignment.start,
mainAxisAlignment: MainAxisAlignment.center,
children: [
  Padding(
    padding: const EdgeInsets.all(20),
    child: Center(
      child: Text("Welcome back",style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold,
          color:Colors.indigo ),),
    ),
  ),
TextFormField( controller: emailController,
  keyboardType: TextInputType.emailAddress,
  decoration: const InputDecoration(
        labelText: "Email",
  prefixIcon: Icon(Icons.email)),
  validator: (value)
          {if (value == null ||value.isEmpty)
  return "Email required";
 if (!value.contains('@'))
  return "Enter valid email";
  return null;},
),
  const SizedBox(height: 10),
TextFormField( controller: passwordController,
obscureText: true, decoration: const
 InputDecoration(labelText: "Password",
 prefixIcon: Icon(Icons.lock_outlined)),
  validator: (value)
  { if (value == null || value.isEmpty)
          return "Password required";
          if (value.length < 6)
            return "Min 6 characters";
          return null; }, ),
  const SizedBox(height: 20),
  DropdownButtonFormField<String>(
          value: usertype,
          decoration: InputDecoration(
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.indigo)
          ),
            labelText: "Select user type",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),prefixIcon: Icon(Icons.groups_outlined)
          ),
          items: [
            DropdownMenuItem(
              value: "volunteer",
                child: Text("Volenteer")),
            DropdownMenuItem(
              value: "Organization",
                child: Text("Organization"))
          ],
  onChanged: (value){
  },
          validator: (value){
            if (value ==null){
              return "please choose a user type";
            }
            return null;
          },
  ),
  SizedBox(height: 30,),
  ElevatedButton( onPressed: (){
    if (
    _formKey.currentState!.validate());},
 style:
         ElevatedButton.styleFrom(
           backgroundColor: Colors.indigo,
             minimumSize:
 const Size(double.infinity, 50)
         ),
         child:  Text("Login",style: TextStyle(
           fontWeight: FontWeight.bold,fontSize: 18
         ),), ),
         const SizedBox(height: 10),
  Row( mainAxisAlignment: MainAxisAlignment.center,
  children: [ const Text("Don't have an account?"),
      TextButton(child: Text("sigin in",style: TextStyle(
        color: Colors.indigo,
      ),)
      ,onPressed: (){
        Navigator.push(context, MaterialPageRoute(builder:(context)=>SignUpPage()));
        },
      )
],)],),),),
       ),
     ),
   ),);}}
