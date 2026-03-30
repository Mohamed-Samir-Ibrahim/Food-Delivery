import 'package:flutter/material.dart';
import 'package:latlong2/latlong.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Food Delivary',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.orange),
      home: const Scaffold(),
    );
  }
}

class FoodItem {
  final String name;
  final double price;
  final int calories;
  final String category;
  final String imageUrl;

  FoodItem(this.name, this.price, this.calories, this.category, this.imageUrl);
}

class Restaurant {
  final String name;
  final LatLng location;
  final String address;

  Restaurant(this.name, this.location, this.address);
}

class Order {
  final String id;
  final List<FoodItem> items;
  final double total;
  final DateTime orderTime, estimatedDelivery;
  final String status;
  final Restaurant restaurant;
  final LatLng customerLocation;
  final String customerAddress;
  final double distance;

  Order(
      {required this.id, required this.items, required this.total, required this.orderTime, required this.estimatedDelivery, required this.status, required this.restaurant, required this.customerLocation, required this.customerAddress, required this.distance});
}
