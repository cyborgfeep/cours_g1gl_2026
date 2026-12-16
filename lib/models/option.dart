import 'package:flutter/material.dart';

class Option {
  String title;
  Color color;
  IconData icon;

  Option({required this.title, required this.color, required this.icon});

  static List<Option> optionList = [
    Option(title: 'Transferts', icon: Icons.person, color: Colors.deepPurple),
    Option(
      title: 'Paiements',
      icon: Icons.shopping_cart,
      color: Colors.orangeAccent,
    ),
    Option(title: 'Credits', icon: Icons.phone_android, color: Colors.blue),
    Option(title: 'Coffres', icon: Icons.camera, color: Colors.pinkAccent),
    Option(title: 'Cadeaux', icon: Icons.card_giftcard, color: Colors.green),
    Option(title: 'Carte', icon: Icons.wallet, color: Colors.purpleAccent),
    Option(title: 'Transports', icon: Icons.bus_alert, color: Colors.brown),
  ];
}
