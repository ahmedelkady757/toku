import 'package:flutter/material.dart';
import 'package:toku/components/custom_item_component.dart';
import 'package:toku/models/item_model.dart';

class NumbersPage extends StatelessWidget {
  NumbersPage({super.key});
  List<ItemModel> numbers = const [
    ItemModel(
        image: 'assets/images/numbers/one.png',
        jabTitle: 'ichi',
        engTitle: 'One',
        soundPath: 'sounds/numbers/one_sound.mp3'),
    ItemModel(
        image: 'assets/images/numbers/two.png',
        jabTitle: 'Ni',
        engTitle: 'Two',
        soundPath: 'sounds/numbers/two_sound.mp3'),
    ItemModel(
        image: 'assets/images/numbers/three.png',
        jabTitle: 'San',
        engTitle: 'Three',
        soundPath: 'sounds/numbers/three_sound.mp3'),
    ItemModel(
        image: 'assets/images/numbers/four.png',
        jabTitle: 'Shi',
        engTitle: 'Four',
        soundPath: 'sounds/numbers/four_sound.mp3'),
    ItemModel(
        image: 'assets/images/numbers/five.png',
        jabTitle: 'Go',
        engTitle: 'Five',
        soundPath: 'sounds/numbers/five_sound.mp3'),
    ItemModel(
        image: 'assets/images/numbers/six.png',
        jabTitle: 'Roku',
        engTitle: 'Six',
        soundPath: 'sounds/numbers/six_sound.mp3'),
    ItemModel(
        image: 'assets/images/numbers/seven.png',
        jabTitle: 'Sebun',
        engTitle: 'Seven',
        soundPath: 'sounds/numbers/seven_sound.mp3'),
    ItemModel(
        image: 'assets/images/numbers/eight.png',
        jabTitle: 'hachi',
        engTitle: 'Eight',
        soundPath: 'sounds/numbers/eight_sound.mp3'),
    ItemModel(
        image: 'assets/images/numbers/nine.png',
        jabTitle: 'Kyū',
        engTitle: 'Nine',
        soundPath: 'sounds/numbers/nine_sound.mp3'),
    ItemModel(
      image: 'assets/images/numbers/ten.png',
      jabTitle: 'Jū',
      engTitle: 'Ten',
      soundPath: 'sounds/numbers/ten_sound.mp3',
    )
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Numbers',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.brown,
      ),
      body: ListView.builder(
        itemCount: numbers.length,
        itemBuilder: (context, index) {
          return CustomItemComponent(
            numbers[index],
            const Color(
              0xFFF09135,
            ),
          );
        },
      ),
    );
  }
}

List<Widget> callItemsBuilder(List<ItemModel> numbers) {
  List<Widget> filledList = [];
  for (int i = 0; i < numbers.length; i++) {
    filledList.add(
      CustomItemComponent(
        numbers[i],
        const Color(0xFFF09135),
      ),
    );
  }
  return filledList;
}
