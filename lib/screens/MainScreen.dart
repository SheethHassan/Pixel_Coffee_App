import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:simple_coffee_app/Models/coffee.dart';
import 'package:simple_coffee_app/Models/coffee_shop.dart';
import 'package:simple_coffee_app/auth/LoginScreen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:simple_coffee_app/auth/userprofile.dart';
import 'package:simple_coffee_app/widgets/coffee_card.dart';

class Mainscreen extends StatefulWidget {
  const Mainscreen({super.key});

  @override
  State<Mainscreen> createState() => _MainscreenState();
}

class _MainscreenState extends State<Mainscreen> {
  final CoffeeShop _coffeeShop = CoffeeShop();
  
  Future Logout() async{
    await FirebaseAuth.instance.signOut();
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("User Logged Out")));
    Navigator.pushReplacement(
        context, MaterialPageRoute(
        builder: (context)=> LoginScreen()));
  }
  // Get the currently signed-in user
  final User? user = FirebaseAuth.instance.currentUser;
int currentPageIndex = 0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //appBar
      appBar: AppBar(
        leading: Icon(Icons.menu, color: Color.fromRGBO(92, 81, 70, 1),),
        actions: [
          Padding(
            padding: EdgeInsets.only(right:20.0),
            child:IconButton(
              onPressed: (){
                Navigator.push(
                  context, MaterialPageRoute(
                    builder:(context) => profile(),));
              },
               icon: Icon(Icons.person, color:Color.fromRGBO(92, 81, 70, 1)),)
            ), 
        ],
      ),
      bottomNavigationBar:NavigationBar(
        selectedIndex: currentPageIndex,
        onDestinationSelected: (int index){
          setState(() {
            currentPageIndex = index;
            
          });
        },
        destinations: const <Widget> [
          NavigationDestination(
            icon:Icon(Icons.home, color: Color.fromRGBO(92, 81, 70, 1),),label: "Home"),
            NavigationDestination(
              icon: Icon(Icons.shopping_cart, color: Color.fromRGBO(92, 81, 70, 1),), label: "Cart"),
              NavigationDestination(
                icon: Icon(Icons.favorite, color: Color.fromRGBO(92, 81, 70, 1),), label: "Wishlist", ),
              NavigationDestination(
                icon: Icon(Icons.notifications, color:Color.fromRGBO(92, 81, 70, 1),), label: "Notifications")
        ],

      ),
      body: Column(
        children: [
          SizedBox(height: 25.0,),

          Padding(
            padding:EdgeInsets.symmetric(horizontal:35.0),
            child:Text(
              'Dreams Come True with Pixel Coffee!',
              style:GoogleFonts.pressStart2p(
                textStyle: TextStyle(
                  fontSize: 20.0,
              )
            ),
            ),
            ),
            SizedBox(height: 25.0,),
            Padding(
              padding:EdgeInsets.all(16),
              child: TextField(
                decoration: InputDecoration(
                  hint: Text('Find your coffee...'),
                  hintStyle: TextStyle(
                    color: Color.fromRGBO(92, 81, 70, 1),
                  ),
                  prefixIcon: Icon(Icons.search, color: Color.fromRGBO(92, 81, 70, 1),),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color.fromRGBO(92, 81, 70, 1)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color.fromRGBO(92, 81, 70, 1))
                  )
                ),
              ),
              ),
              SizedBox(height: 25.0,),

              Expanded(
                  child: ListView.builder(
                    itemCount: _coffeeShop.coffeeShop.length ,
                    itemBuilder: (context, index) {
                      //get individial coffee
                      Coffee eachCoffee = _coffeeShop.coffeeShop[index];


                      //return the tile for this coffee

                      return CoffeeCard(coffee: eachCoffee);
                    },),
                )
        ],
        
      ),
      //horizontal listview
    );
  
  }
}