import 'package:material_ui/material_ui.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of 10 posts.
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
      authorName: 'John Joseph Cruz',
      date: 'November 23',
      text: 'Tara laro Pickleball!?',
      likes: 200,
      // TODO: Add an image file named post_image.png to assets/images/,
      // or change this path to your own image. If the file is missing,
      // the card shows a grey placeholder instead of crashing.
      avatarAsset: 'assets/images/cruz.jpg',
      imageAsset: 'assets/images/pickleball.webp',
    ),
    Post(
      authorName: 'Alsem Nheil Aleta',
      date: 'November 25',
      text: 'LF Buyer Bulick Panabong PM lang.',
      likes: 64,
      avatarAsset: "assets/images/alsem.jpg",
      imageAsset: 'assets/images/bulick.webp',
    ),
    Post(
      authorName: 'ONE OK ROCK',
      date: 'November 30',
      text:
          '''When We Were Young is back and we're super excited to be part of it!
    See you all in Las Vegas on Oct 16th 2027!
    
    Presale starts Fri 11/20 10am PST.
    www.whenwewereyoungfestival.com/tickets
    #ONEOKROCK''',
      likes: 88,
      avatarAsset: 'assets/images/oor.jpg',
      imageAsset: "assets/images/fever_oor.jpg",
    ),
    Post(
      authorName: 'Philippine Concerts',
      date: 'November 29',
      text: '👥👑👀',
      likes: 679,
      avatarAsset: "assets/images/pc.png",
      imageAsset: null,
    ),
    Post(
      authorName: 'Carl Johnson',
      date: 'November 30',
      text: 'GTA IV Livestream Game!?.',
      likes: 999,
      avatarAsset: "assets/images/cj.jpg",
      imageAsset: null,
    ),
    Post(
      authorName: 'Linya-Lines',
      date: 'December 2',
      text: 'Maraming salamat sa musika, Dong!',
      likes: 91,
      avatarAsset: "assets/images/linya.jpg",
      imageAsset: "assets/images/dong.jpg",
    ),
    Post(
      authorName: 'Dave Bautista',
      date: 'December 3',
      text: 'Makikilala mo ang isang tao base sa spotify wrapped niya.',
      likes: 47,
      avatarAsset: "assets/images/batista.webp",
      imageAsset: null,
    ),
    Post(
      authorName: 'Obey Katoto',
      date: 'December 3',
      text:
          'Dr Doom, si RDJ nga ba o si Cillian Murphy? Drop your comments below mga katoto orayt!',
      likes: 112,
      avatarAsset: "assets/images/obey.jpg",
      imageAsset: "assets/images/doom.jpg",
    ),
    Post(
      authorName: 'Gerard Way',
      date: 'November 14',
      text:
          'Thank you for a wonderful night, Manila! You guys rock! Mahal namin kayo! See you next time!',
      likes: 1000,
      avatarAsset: "assets/images/mcr.jpg",
      imageAsset: "assets/images/arena.jpg",
    ),
  ];

  late final List<bool> _isLiked = List<bool>.filled(_posts.length, false);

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
