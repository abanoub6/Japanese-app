import 'package:flutter/material.dart';
import 'package:toku/components/item.dart';

import '../models/numbers.dart';

class PhrasesPage extends StatelessWidget {
  const PhrasesPage({Key? key}) : super(key: key);
  final List<ItemModel> numbers = const [
    ItemModel(
        sound: 'sounds/phrases/i_love_programming.wav',
        enName: 'I Love Programing',
        jpName: 'Puroguramingu ga daisuki'),
    ItemModel(
        sound: 'sounds/phrases/programming_is_easy.mp3',
        enName: 'Programing is easy',
        jpName: 'Puroguramingu wa kantandesu'),
    ItemModel(
        sound: 'sounds/phrases/what_is_your_name.mp3',
        enName: 'What is your name',
        jpName: 'Anata no namae wa nandesuka'),
    ItemModel(
        sound: 'sounds/phrases/i_love_anime.mp3',
        enName: 'I Love Anime',
        jpName: 'Watashi wa anime ga daisukidesu'),
    ItemModel(
        sound: 'sounds/phrases/where_are_you_going.wav',
        enName: 'Where are you going',
        jpName: 'Doko ni iku no'),
    ItemModel(
        sound: 'sounds/phrases/how_are_you_feeling.wav',
        enName: 'How are you feeling',
        jpName: 'Go kibun wa ikagadesu ka'),
    ItemModel(
        sound: 'sounds/phrases/are_you_coming.wav',
        enName: 'Are you coming',
        jpName: 'Kimasu ka'),
    ItemModel(
        sound: 'sounds/phrases/yes_im_coming.wav',
        enName: 'Yes i am coming',
        jpName: 'Hai, kimasu'),
    ItemModel(
        sound: 'sounds/phrases/dont_forget_to_subscribe.wav',
        enName: 'Do not forget to subscribe',
        jpName: 'Wasurezu ni kōdoku shite kudasai'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Phrases'),
        ),
        body: ListView.builder(
            itemCount: numbers.length,
            itemBuilder: (context, index) {
              return Item(color: Color(0xffCEEEE8), number: numbers[index]);
            }));
  }
}
