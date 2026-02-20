import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:simple_coffee_app/auth/authGate.dart';
import 'package:simple_coffee_app/main.dart';
import 'package:simple_coffee_app/auth/RegisterScreen.dart';
import '../screens/MainScreen.dart';

class LoginScreen extends StatefulWidget{

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  //TextField Controllers
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool isLoading = false;

  //signin
  Future <void> SignIn() async{
    if(isLoading) return;

    setState(() {
      isLoading = true;
    });
    try{
         await FirebaseAuth.instance.signInWithEmailAndPassword(
      email:_emailController.text.trim(),
       password: _passwordController.text.trim()
       );
       if(!mounted) return;
       Navigator.pushReplacement(
        context, MaterialPageRoute(
          builder:(context) => Mainscreen())
          );
    }
    on FirebaseException catch(e){
      if(!mounted) return;
      // Handle login errors here (e.g., show a dialog or SnackBar)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text('Incorrect email or password.'),
          shape: StadiumBorder(),
          backgroundColor: Color.fromRGBO(224, 48, 48, 1),
          behavior: SnackBarBehavior.floating,
          margin: EdgeInsets.only(left:20, right:20, bottom:80),
          duration: const Duration(seconds:1),
        ));
    }
    catch (e){
      print("Unexpected error happened: $e");
    }
    finally{
      if(mounted){
         setState(() {
        isLoading = false;
      });

      }
     
    }
  }
  //dispose for helping memory leak
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }




  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(18.0, 130.0, 18.0, 18.0),
          child: Column(
            children: [
              Image(image: AssetImage('assets/image/mainlogocofee.png'), width: 150.0, height: 180.0,),
              Text(
                'Login'
                //add style later
                ),
                SizedBox(height: 30.0,),
                Form(
                  key:_formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _emailController,
                        validator: (value) {
                          if(value == null || value.isEmpty){
                            return 'Email is required';
                          }
                          if(!value.contains('@gmail')){
                            return "Enter a valid email";
                          }
                          return null;
                           
                        },

                        decoration: InputDecoration(
                          label: Text('Enter your Email'),
                          labelStyle: TextStyle(
                            fontSize: 14,
                            color: Color.fromRGBO(92, 81, 70, 1)
                          ),
                          prefixIcon: Icon(Icons.email_outlined, color:Colors.brown),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.brown, width: 2)
                          ),
                        ),
                      ),
                      SizedBox(height: 20.0),
                      TextFormField(
                        controller: _passwordController,
                        validator:(value){
                          if(value == null){
                            return "Password Required";
                          }
                          if(value.length <8){
                            return "Password must be atleast 8 characters";
                          }
                          return null;
                        },
                        obscureText: true,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.lock_outline, color: Colors.brown),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12)
                          ),
                          label: Text('Enter your Password'),
                          labelStyle: TextStyle(
                            color: Color.fromRGBO(92, 81, 70, 1),
                            fontSize: 14
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color: Colors.brown, width: 2)
                          )
                        ),
                      ),
                      SizedBox(height: 20.0,),
                      ElevatedButton(
                        onPressed:isLoading
                          ?null
                          :(){
                          if(_formKey.currentState!.validate()){
                            SignIn();
                          }
                        },
                        style: ElevatedButton.styleFrom(
                            foregroundColor: Color(0xFFEDE0D4),
                            backgroundColor: Color(0xFF7B5A50)
                        ),
                          child: isLoading
                          ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          ): const Text('Log In')
                      ),
                        SizedBox(height: 20.0,),
                        TextButton(
                          onPressed: (){
                            Navigator.pushReplacement(
                              context, MaterialPageRoute(
                                builder:(context) => Registerscreen()));
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: Color.fromRGBO(92, 81, 70, 1)

                          ),
                           child: Text("Don't have an Account?")),
                    ],
                  ),
                  ),    
            ],
          ),
        ),
      ),
    );
  }
}