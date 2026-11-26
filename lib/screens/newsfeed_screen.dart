import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of two posts.
// TODO: Post 1 is YOUR post. Replace 'Your Name' with your own name
// and write your own post text.
// TODO: Post 2 is by a CLASSMATE you pick. Replace "Classmate's Name"
// with their name and write their post text.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    this.avatarAsset,
    this.imageAsset,
  });

  final String authorName;
  final String date;
  final String text;
  int likes;
  final String? imageAsset;
  final String? avatarAsset;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  final List<bool> _isLiked = [false, false];
  final List<Post> _posts = [
    Post(
      authorName: 'Jhon Kelly Pielago',
      date: 'November 23',
      text: 'Grabe traffic sabayan pa ng mga kamote sa daan!',
      likes: 100,
      avatarAsset: 'assets/images/profile_image.jpg',
      imageAsset: null,
    ),
    Post(
      authorName: "John Joseph Cruz",
      date: 'December 10',
      text: 'Tara laro Pickleball!?',
      likes: 200,
      // TODO: Add an image file named post_image.png to assets/images/,
      // or change this path to your own image. If the file is missing,
      // the card shows a grey placeholder instead of crashing.
      avatarAsset: 'assets/images/cruz.jpg',
      imageAsset: 'assets/images/pickleball.webp',
    ),
  ];

  void _likePost(int index) {
  setState(() {
    if (_isLiked[index]) {
      _posts[index].likes--;
      _isLiked[index] = false;
    } else {
      _posts[index].likes++;
      _isLiked[index] = true;
    }
  });
}

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          avatarAsset: post.avatarAsset,
          imageAsset: post.imageAsset,
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
