import 'package:flutter/material.dart';

import '../widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  static const _posts = [
    _Post(
      'Jobert Ortega',
      'whatzuuuuuuuuuuuupp',
      'December 17',
      108,
      avatarAsset: 'assets/images/NUCCITLogo_Black.png',
    ),
    _Post(
      'lex',
      'Loooooking fooor kasuntukan',
      'December 10',
      809,
      imageAsset: 'assets/images/owl.jpg',
    ),
    _Post('Sophia', 'loookinggg for job inquiries', 'December 3', 31),
    _Post(
      'Daniel',
      'Here’s a look at our project board.',
      'December 11',
      47,
      showPlaceholder: true,
    ),
    _Post('Ethan', 'Looking for internship opportunities.', 'December 16', 16),
    _Post(
      'Lexieee',
      'Photos from the campus fair.',
      'December 25',
      62,
      showPlaceholder: true,
    ),
    _Post('Noah', 'Thanks for helping with the demo!', 'December 7', 23),
    _Post(
      'Lia',
      'A sneak peek at our poster.',
      'December 8',
      39,
      showPlaceholder: true,
    ),
    _Post('Jonathan', 'Good luck on the practical exam!', 'December 10', 54),
    _Post(
      'Sofia',
      'One more photo from our exhibit.',
      'December 10',
      71,
      showPlaceholder: true,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];

        return NewsfeedCard(
          userName: post.name,
          postContent: post.message,
          date: post.date,
          numOfLikes: post.likes,
          hasImage: post.showPlaceholder || post.imageAsset != null,
          imageAsset: post.imageAsset,
          avatarAsset: post.avatarAsset,
        );
      },
    );
  }
}

class _Post {
  const _Post(
    this.name,
    this.message,
    this.date,
    this.likes, {
    this.showPlaceholder = false,
    this.imageAsset,
    this.avatarAsset,
  });

  final String name;
  final String message;
  final String date;
  final int likes;
  final bool showPlaceholder;
  final String? imageAsset;
  final String? avatarAsset;
}
