import 'package:flutter/material.dart';
import 'package:animation_flutter/models/milkshake_model.dart';

class MilkshakeService {
  static final List<MilkshakeModel> _milkshakes = [
    MilkshakeModel(
      image: 'assets/images/banhoney.png',
      name: 'Banhoney',
      price: '12.00',
      color: const Color.fromARGB(255, 255, 140, 0),
    ),
    MilkshakeModel(
      image: 'assets/images/strawmilk.png',
      name: 'Strawmilk',
      price: '11.00',
      color: const Color.fromARGB(255, 255, 0, 0),
    ),
    MilkshakeModel(
      image: 'assets/images/chocoffe.png',
      name: 'Chocoffee',
      price: '15.00',
      color: const Color.fromARGB(255, 66, 14, 3),
    ),
    MilkshakeModel(
      image: 'assets/images/cosmoberry.png',
      name: 'Cosmoberry',
      price: '10.00',
      color: const Color.fromARGB(255, 97, 22, 218),
    ),
  ];

  static List<MilkshakeModel> getMilkshakes() => _milkshakes;
}

