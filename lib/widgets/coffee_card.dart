import 'package:flutter/material.dart';
import 'package:simple_coffee_app/Models/coffee.dart';
class CoffeeCard extends StatelessWidget {
  final Coffee coffee;
  const CoffeeCard({super.key, required this.coffee});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: EdgeInsetsGeometry.all(12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(8),
      ),
      child: ListTile(
        leading: Image.asset(
          coffee.image,
          width: 50,
          height: 50,
          fit: BoxFit.cover,),
          title: Text(coffee.name),
          subtitle: Text('\$${coffee.price}'),
      ),
    );
  }
}