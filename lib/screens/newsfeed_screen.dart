import 'package:material_ui/material_ui.dart';

import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsFeedCard(
          userName: 'Kyle Reinne S. Diala',
          avatarText: 'KD',
          postContent: 'Hello, Flutter! This is my first newsfeed application.',
          numOfLikes: 100,
          date: 'December 9',
          hasImage: false,
        ),
        NewsFeedCard(
          userName: 'Roben Juanatas',
          avatarText: 'RJ',
          postContent: 'Kicking off the holiday season! #December',
          numOfLikes: 200,
          date: 'December 2',
          hasImage: true,
          imagePath: 'assets/images/post.jpg',
        ),
        NewsFeedCard(
          userName: 'Cyrus Robles',
          avatarText: 'CR',
          postContent: 'Testing the image placeholder widget.',
          numOfLikes: 150,
          date: 'December 9',
          hasImage: true,
        ),
      ],
    );
  }
}
