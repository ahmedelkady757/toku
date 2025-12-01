import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:toku/components/item_info.dart';
import 'package:toku/models/item_model.dart';

class CustomItemComponent extends StatelessWidget {
  CustomItemComponent(this.itemModel, this.color);
  final ItemModel itemModel;
  final player = AudioPlayer();
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 100,
          height: 95,
          color: const Color(0xFFFFF3DF),
          child: Image.asset(itemModel.image!),
        ),
        Container(
          color: color,
          child: ItemInfo(
            itemModel: itemModel,
            color: color,
          ),
        ),
      ],
    );
  }
}
