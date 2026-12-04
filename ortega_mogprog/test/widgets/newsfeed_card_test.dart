import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ortega_mogprog/widgets/newsfeed_card.dart';

void main() {
  testWidgets('like can be toggled on and off', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(360, 800),
        builder: (context, child) => const MaterialApp(
          home: Scaffold(
            body: NewsfeedCard(
              userName: 'Test User',
              postContent: 'Test post',
              date: 'Today',
              numOfLikes: 10,
            ),
          ),
        ),
      ),
    );

    expect(find.text('10'), findsOneWidget);
    expect(find.byIcon(Icons.thumb_up_alt_outlined), findsOneWidget);

    await tester.tap(find.byType(TextButton).first);
    await tester.pump();

    expect(find.text('11'), findsOneWidget);
    expect(find.byIcon(Icons.thumb_up), findsOneWidget);

    await tester.tap(find.byType(TextButton).first);
    await tester.pump();

    expect(find.text('10'), findsOneWidget);
    expect(find.byIcon(Icons.thumb_up_alt_outlined), findsOneWidget);
  });
}
