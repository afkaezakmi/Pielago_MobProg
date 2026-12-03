import 'package:material_ui/material_ui.dart';
import '../widgets/notification.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  static const List<_NotificationEntry> _notifications = [
    _NotificationEntry(
      name: 'Jhon Kelly Pielago',
      postLabel: 'Posted: Post',
      description: 'You have memories to look back on today.',
      avatarAsset: "assets/images/profile_image.jpg",
    ),
    _NotificationEntry(
      name: 'John Joseph Cruz',
      postLabel: 'Posted: Post',
      description: 'John Joseph Cruz posted something you want to checkout!',
      avatarAsset: "assets/images/cruz.jpg",
    ),
    _NotificationEntry(
      name: 'ONE OK ROCK',
      postLabel: 'Posted: Post',
      description: 'ONE OK Rock posted something you are interested in.',
      avatarAsset: "assets/images/oor.jpg",
    ),
    _NotificationEntry(
      name: 'Alsem Nheil Aleta',
      postLabel: 'Liked: Post',
      description: 'Liked your recent post.',
      avatarAsset: "assets/images/alsem.jpg",
    ),
    _NotificationEntry(
      name: 'Philippine Concerts',
      postLabel: 'Posted: Post',
      description: 'Check out the latest updates from Philippine Concerts.',
      avatarAsset: "assets/images/pc.png",
    ),
    _NotificationEntry(
      name: 'My Chemical Romance',
      postLabel: 'Posted: Post',
      description:
          'Invited you to follow their Page. You recenty liked their post.',
      avatarAsset: "assets/images/mcr.jpg",
    ),
    _NotificationEntry(
      name: 'Dave Bautista',
      postLabel: 'Posted: Post',
      description: 'Send you a friend request.',
      avatarAsset: "assets/images/batista.webp",
    ),
    _NotificationEntry(
      name: 'Carl Johnson',
      postLabel: 'Posted: Post',
      description: 'Invited you to follow Rockstar Games.',
      avatarAsset: "assets/images/cj.jpg",
    ),
    _NotificationEntry(
      name: 'Castillo Marc',
      postLabel: 'Posted: Post',
      description: 'Invited you to join the public group Hackathon All Day.',
      avatarAsset: "assets/images/marc.jpg",
    ),
    _NotificationEntry(
      name: 'Adrian Joseph Salim',
      postLabel: 'Commented: Post',
      description: 'Commented on your post: "Ingat palagi kels!".',
      avatarAsset: "assets/images/adrian.jpg",
    ),
    _NotificationEntry(
      name: 'Howard',
      postLabel: 'Posted: Post',
      description: 'Mentioned you in a post.',
      avatarAsset: "assets/images/howard.jpg",
    ),
    _NotificationEntry(
      name: 'John Joseph Cruz',
      postLabel: 'Liked: Post',
      description: 'Reacted to your post.',
      avatarAsset: "assets/images/cruz.jpg",
    ),
    _NotificationEntry(
      name: 'Lolobads',
      postLabel: 'Live',
      description: 'Lolobads is live now! Hop in to watch their stream.',
      avatarAsset: "assets/images/lolobads.jpg",
    ),
    _NotificationEntry(
      name: 'Beepo',
      postLabel: 'Posted: Post',
      description: 'You are featured on public engangement lists this week.',
      avatarAsset: "assets/images/beepo.jpg",
    ),
    _NotificationEntry(
      name: 'Jhon Kelly Pielago',
      postLabel: 'Story',
      description: 'Your last story got 50 views before it expired.',
      avatarAsset: "assets/images/profile_image.jpg",
    ),
    _NotificationEntry(
      name: 'Meme Fun',
      postLabel: 'Posted: Post',
      description:
          'Invited you to follow their page. You recently liked their post.',
      avatarAsset: "assets/images/memes.jpg",
    ),
    _NotificationEntry(
      name: 'John Joseph Cruz',
      postLabel: 'Posted: Post',
      description: 'Reacted to your comment on his post.',
      avatarAsset: "assets/images/cruz.jpg",
    ),
    _NotificationEntry(
      name: 'Angel Singson',
      postLabel: 'Posted: Post',
      description: 'Reacted to your post.',
      avatarAsset: "assets/images/angel.jpg",
    ),
    _NotificationEntry(
      name: 'StickVival',
      postLabel: 'Posted: Post',
      description:
          'A page you recently viewed, invited you to join their private group StickVival: Survivors.',
      avatarAsset: "assets/images/stick.jpg",
    ),
    _NotificationEntry(
      name: 'Jojo Kujo',
      postLabel: 'Posted: Post',
      description:
          'Reacted to your comment: "Wala na tayo magagawa diyan HAHAHAHA".',
      avatarAsset: "assets/images/jotaro.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _notifications.length,
      itemBuilder: (context, index) {
        final item = _notifications[index];
        return NotificationItem(
          name: item.name,
          postLabel: item.postLabel,
          description: item.description,
          avatarAsset: item.avatarAsset,
        );
      },
    );
  }
}

class _NotificationEntry {
  final String name;
  final String postLabel;
  final String description;
  final String? avatarAsset;

  const _NotificationEntry({
    required this.name,
    required this.postLabel,
    required this.description,
    this.avatarAsset,
  });
}
