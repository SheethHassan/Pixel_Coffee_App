import 'package:flutter/material.dart';
import 'package:simple_coffee_app/Models/coffee.dart';


class CoffeeShop extends ChangeNotifier {


//coffee for sale

final List <Coffee> _shop=[

  //black coffee
  Coffee(
    name: "Cappuncino",
      price: 1.2,
       image: "assets/image/cappuccino.png"),

  Coffee(
    name: "Espresso",
      price: 0.7,
       image: "assets/image/espresso.png"),       
];

// user cart

List <Coffee> _UserCart = [];

// get coffee list

List <Coffee> get coffeeShop => _shop;

//get User Cart

List <Coffee> get UserCart => _UserCart;

//add items to cart
void addItemtoCart(Coffee coffee){
  _UserCart.add(coffee);
  notifyListeners();

}

//remove item from cart

void removeItemfromCart(Coffee coffee){
  _UserCart.remove(coffee);
  notifyListeners();
}

}
