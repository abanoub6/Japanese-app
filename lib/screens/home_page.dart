import 'package:flutter/material.dart';
import 'package:toku/components/category_item.dart';
import 'package:toku/screens/colors_page.dart';
import 'package:toku/screens/family_members_page.dart';
import 'package:toku/screens/numbers_page.dart';
import 'package:toku/screens/phrases_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Toku',
          style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                color: const Color(0xff1E88E5),
                fontSize: 36,
              ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => NumbersPage()),
              );
            },
            text: 'Numbers',
            color: const Color(0xffE9D7FF),
            icon: Icons.numbers,
          ),
          Category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const FamilyMembersPage()),
              );
            },
            text: 'Family Members',
            color: const Color(0xffFFDFE3),
            icon: Icons.family_restroom,
          ),
          Category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ColorsPage()),
              );
            },
            text: 'Colors',
            color: const Color(0xffFEF0BF),
            icon: Icons.color_lens,
          ),
          Category(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const PhrasesPage()),
              );
            },
            text: 'Phrases',
            color: const Color(0xffCEEEE8),
            icon: Icons.chat,
          ),
        ],
      ),
    );
  }
}
