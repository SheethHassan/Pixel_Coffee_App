import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:simple_coffee_app/auth/LoginScreen.dart';

class Registerscreen extends StatefulWidget {
  const Registerscreen({super.key});

  @override
  State<Registerscreen> createState() => _RegisterscreenState();
}

class _RegisterscreenState extends State<Registerscreen> {


  //TextField Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPassController = TextEditingController();


  bool isLoading = false; //loading

  // 
  //register
  
  Future <void> register() async{
    if(isLoading) return;

    setState(() {
      isLoading = true;
    });
    try{
      if (passwordConfirmed()){
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
            email: _emailController.text.trim(),
            password: _passwordController.text.trim()
        );
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Account Created'))
        );
        Navigator.pushReplacement(
            context, MaterialPageRoute(
          builder: (context) => LoginScreen(),));

      }

    }
    catch (e){
      print("Unexpectred error happened");

    }
    finally{
      setState(() {
        isLoading = false;
      });
    }
  }

  bool passwordConfirmed(){
    if(_passwordController.text.trim() == _confirmPassController.text.trim()){
      return true;
    }else{
      return false;
    }
  }

  //dispose for helping memory leak
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPassController.dispose();
    super.dispose();
  }


  final _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(25.0, 130.0, 25.0, 18.0),
        child: Column(
          children: [
            Image(image:AssetImage('assets/image/mainlogocofee.png'),width: 150.0, height: 150.0,),
            Text('Register'),
            SizedBox(height: 30,),
            Form(
              key:_formKey,
              child:Column(
                children: [
                  TextFormField(
                    controller:_nameController ,
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return "Enter name";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      label: Text('Enter your Name'),
                      labelStyle:TextStyle(
                        color: Color.fromRGBO(92, 81, 70, 1),
                        fontSize: 14
                      ),
                      prefixIcon: Icon(Icons.person, color: Colors.brown),
                      border: OutlineInputBorder(
                        borderRadius:BorderRadius.circular(12),
                      ),
                       focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Colors.brown,
                          width: 2
                        )
                      )
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _emailController,
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return "Enter Email";
                      }
                      if(!value.contains("@")){
                        return "Please Enter valid email";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      label: Text('Enter your Email'),
                      labelStyle: TextStyle(
                        color: Color.fromRGBO(92, 81, 70, 1),
                        fontSize: 14
                      ),
                      prefixIcon: Icon(Icons.email_outlined, color: Colors.brown,),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.brown, width: 2)
                      )
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _passwordController,
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return "Confirm password";
                      }
                      if(value.length < 8){
                        return "Password must include more than 8 characters";
                      }
                      return null;
                    },
                    obscureText: true,
                    decoration: InputDecoration(
                      label: Text('Enter Password'),
                      labelStyle: TextStyle(
                        color: Color.fromRGBO(92, 81, 70, 1),
                        fontSize: 14
                      ),
                      prefixIcon: Icon(Icons.lock, color: Colors.brown),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.brown, width: 2)
                      )
                    ),
                  ),
                  SizedBox(height: 15),
                  TextFormField(
                    controller: _confirmPassController,
                    validator: (value){
                      if(value == null || value.isEmpty){
                        return "Enter password";
                      }
                      if(value.length < 8){
                        return "Password must include more than 8 characters";
                      }
                      return null;
                    },
                    obscureText: true,
                    decoration: InputDecoration(
                      label: Text('Confirm Password'),
                      labelStyle: TextStyle(
                        color: Color.fromRGBO(92, 81, 70, 1),
                        fontSize: 14
                      ),
                      prefixIcon: Icon(Icons.lock, color: Colors.brown),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12)
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.brown, width: 2)
                      )
                    ),
                  ),
                  SizedBox(height: 30.0),
                  ElevatedButton(
                    onPressed: isLoading
                      ?null
                      :(){
                      if(_formKey.currentState!.validate()){
                        register();
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Color(0xFFEDE0D4),
                      backgroundColor: Color(0xFF7B5A50)
                    ),
                      child: isLoading
                      ?SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                     :const Text('Register'),
                     ),
                     TextButton(
                      onPressed: (){
                        Navigator.pushReplacement(
                          context, MaterialPageRoute(
                            builder:(context) => LoginScreen()));
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Color.fromRGBO(92, 81, 70, 1)
                      ),
                       child: Text('Already have an account?'),
                       ),
                       
                ],
              ) )
          ],
        ),
      ),
    );
  }
}

