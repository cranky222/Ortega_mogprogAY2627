import 'dart:math';

import 'package:flutter/material.dart';

import '../widgets/notification.dart' as notif;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  static const _posts = [
    _NotificationPost('Jobert Ortega', 'whatzuuuuuuuuuuuupp', 'December 17'),
    _NotificationPost('lex', 'Loooooking fooor kasuntukan', 'December 10'),
    _NotificationPost('Sophia', 'loookinggg for job inquiries', 'December 3'),
    _NotificationPost(
      'Daniel',
      'Here’s a look at our project board.',
      'December 11',
    ),
    _NotificationPost(
      'Ethan',
      'Looking for internship opportunities.',
      'December 16',
    ),
    _NotificationPost('Lexieee', 'Photos from the campus fair.', 'December 25'),
    _NotificationPost(
      'Noah',
      'Thanks for helping with the demo!',
      'December 7',
    ),
    _NotificationPost('Lia', 'A sneak peek at our poster.', 'December 8'),
    _NotificationPost(
      'Jonathan',
      'Good luck on the practical exam!',
      'December 10',
    ),
    _NotificationPost(
      'Sofia',
      'One more photo from our exhibit.',
      'December 10',
    ),
  ];

  late final List<_NotificationPost> _notifications = _createNotifications();

  List<_NotificationPost> _createNotifications() {
    final random = Random();
    return List.generate(20, (_) => _posts[random.nextInt(_posts.length)]);
  }

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _notifications.length,
      separatorBuilder: (context, index) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final post = _notifications[index];

        return notif.Notification(
          name: post.name,
          post: post.content,
          description: 'Posted on ${post.date}',
        );
      },
    );
  }
}

class _NotificationPost {
  const _NotificationPost(this.name, this.content, this.date);

  final String name;
  final String content;
  final String date;
}
