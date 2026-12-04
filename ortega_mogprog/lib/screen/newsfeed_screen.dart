import 'package:flutter/material.dart';
import 'package:ortega_mogprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Mark Ortega',
          postContent: 'san maganda pumunta',
          date: '23 hours ago',
          numOfLikes: 108,
        ),
        NewsfeedCard(
          userName: 'shin',
          postContent:
              'I am ortega, from tokyo japan. And i love cats !',
          date: 'December 2, 2026',
          numOfLikes: 809,
          hasImage: true,
        ),
      ],
    );
  }
}
