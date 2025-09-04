import 'package:flutter/material.dart';

class Model {
  final String image;
  final String name;
  final String dse;
  final String experience;
  final int rating;
  final int stories;
  final String nextAvailable;
  final bool isFav;
  Model({
    required this.image,
    required this.name,
    required this.dse,
    required this.experience,
    required this.rating,
    required this.stories,
    required this.nextAvailable,
    required this.isFav,
  });
}

List<Model> modelList = [
  Model(
    image: 'assets/images/img_7.png',
    name: "Dr. Shruti Kedia",
    dse: 'Tooths Dentist',
    experience: '7 Years experience',
    rating: 74,
    stories: 56,
    nextAvailable: '10:00 AM tomorrow',
    isFav: true,
  ),
  Model(
    image: 'assets/images/img_3.png',
    name: "Dr. Watamaniuk",
    dse: 'Tooths Dentist',
    experience: '9 Years experience',
    rating: 74,
    stories: 78,
    nextAvailable: '12:00 AM tomorrow',
    isFav: false,
  ),
  Model(
    image: 'assets/images/img_4.png',
    name: "Dr. Crownover",
    dse: 'Tooths Dentist',
    experience: '5 Years experience',
    rating: 59,
    stories: 86,
    nextAvailable: '11:00 AM tomorrow',
    isFav: true,
  ),
  Model(
    image: 'assets/images/img_6.png',
    name: "Dr. Balestra",
    dse: 'Tooths Dentist',
    experience: '5 Years experience',
    rating: 70,
    stories: 50,
    nextAvailable: '1:00 PM tomorrow',
    isFav: false,
  ),
];
