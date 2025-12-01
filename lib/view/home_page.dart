
import 'package:flutter/material.dart';
import 'package:toku/components/custom_slice.dart';
import 'package:toku/view/colors_page.dart';
import 'package:toku/view/family_page.dart';
import 'package:toku/view/numbers_page.dart';
import 'package:toku/view/phrases_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4D9),
      appBar: AppBar(
        title: const Text(
          'Toku',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF6B4226),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomSlice(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (BuildContext context) {
                  return NumbersPage();
                }),
              );
             },
            text: 'Numbers',
            color: const Color(0xFFF99531),
          ),
          CustomSlice(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (BuildContext context) {
                  return FamilyMembersPage();
                }),
              );
            },
            text: 'Family Members ',
            color: const Color(0xff528032),
          ),
          CustomSlice(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (BuildContext context) {
                  return ColorsPage();
                }),
              );
              },
            text: 'Colors',
            color: const Color(0xFF7D40A2),
          ),
          CustomSlice(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (BuildContext context) {
                  return PhrasesPage();
                }),
              );
             },
            text: 'Phrases',
            color: const Color(0xFF47A5CB),
          ),
        ],
      ),
    );
  }
}
