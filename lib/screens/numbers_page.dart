import 'package:flutter/material.dart';
import 'package:toku/components/item.dart';

import '../models/numbers.dart';

class NumbersPage extends StatelessWidget {
  NumbersPage({Key? key}) : super(key: key);
  final List<ItemModel> numbers = const [
    ItemModel(
        sound: 'sounds/numbers/number_one_sound.mp3',
        image: 'assets/images/numbers/number_one.png',
        enName: 'One',
        jpName: 'Ichi'),
    ItemModel(
        sound: 'sounds/numbers/number_two_sound.mp3',
        image: 'assets/images/numbers/number_two.png',
        enName: 'Two',
        jpName: 'Ni'),
    ItemModel(
        sound: 'sounds/numbers/number_three_sound.mp3',
        image: 'assets/images/numbers/number_three.png',
        enName: 'Three',
        jpName: 'San'),
    ItemModel(
        sound: 'sounds/numbers/number_four_sound.mp3',
        image: 'assets/images/numbers/number_four.png',
        enName: 'Four',
        jpName: 'Shi'),
    ItemModel(
        sound: 'sounds/numbers/number_five_sound.mp3',
        image: 'assets/images/numbers/number_five.png',
        enName: 'Five',
        jpName: 'Go'),
    ItemModel(
        sound: 'sounds/numbers/number_six_sound.mp3',
        image: 'assets/images/numbers/number_six.png',
        enName: 'six',
        jpName: 'Roku'),
    ItemModel(
        sound: 'sounds/numbers/number_seven_sound.mp3',
        image: 'assets/images/numbers/number_seven.png',
        enName: 'Seven',
        jpName: 'Sebun'),
    ItemModel(
        sound: 'sounds/numbers/number_eight_sound.mp3',
        image: 'assets/images/numbers/number_eight.png',
        enName: 'Eight',
        jpName: 'Hachi'),
    ItemModel(
        sound: 'sounds/numbers/number_nine_sound.mp3',
        image: 'assets/images/numbers/number_nine.png',
        enName: 'Nine',
        jpName: 'Kyu'),
    ItemModel(
        sound: 'sounds/numbers/number_ten_sound.mp3',
        image: 'assets/images/numbers/number_ten.png',
        enName: 'Ten',
        jpName: 'Ju')
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Numbers'),
        ),
        body: ListView.builder(
            itemCount: numbers.length,
            itemBuilder: (context, index) {
              return Item(color: Color(0xffE9D7ff), number: numbers[index]);
            }));
  }

  // List<Widget> getList(List<Number> numbers) {
  // List<Widget> itemList = [];
  //for (int i = 0; i < numbers.length; i++) {
  //itemList.add(Item(number: numbers[i]));
  //}
  //return itemList;
}
