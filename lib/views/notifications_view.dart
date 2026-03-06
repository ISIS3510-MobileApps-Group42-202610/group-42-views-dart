import 'package:flutter/material.dart';

// --- Data models ---

enum NotificationType { soldItem, newMessage }

class AppNotification {
  final NotificationType type;
  final String imageUrl;
  final String title;
  final String subtitle;
  final bool isRead;

  const AppNotification({
    required this.type,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.isRead = false,
  });
}

// --- Sample data ---

final List<AppNotification> _sampleNotifications = [
  const AppNotification(
    type: NotificationType.soldItem,
    imageUrl: 'https://picsum.photos/seed/book1/80/80',
    title: 'Calculus Textbook 8th Ed.',
    subtitle: 'Item sold!',
  ),
  const AppNotification(
    type: NotificationType.newMessage,
    imageUrl: 'https://i.pravatar.cc/80?img=3',
    title: 'maria_g',
    subtitle: 'Hey, is the laptop still available?',
  ),
  const AppNotification(
    type: NotificationType.soldItem,
    imageUrl: 'https://picsum.photos/seed/bike2/80/80',
    title: 'Mountain Bike (used)',
    subtitle: 'Item sold!',
    isRead: true,
  ),
  const AppNotification(
    type: NotificationType.newMessage,
    imageUrl: 'https://i.pravatar.cc/80?img=12',
    title: 'carlos_dev',
    subtitle: 'Can you lower the price a bit?',
    isRead: true,
  ),
  const AppNotification(
    type: NotificationType.newMessage,
    imageUrl: 'https://i.pravatar.cc/80?img=25',
    title: 'sofia.z',
    subtitle: 'I can pick it up tomorrow morning if that works',
    isRead: false,
  ),
  const AppNotification(
    type: NotificationType.soldItem,
    imageUrl: 'https://picsum.photos/seed/desk3/80/80',
    title: 'IKEA Desk Lamp',
    subtitle: 'Item sold!',
    isRead: true,
  ),
  const AppNotification(
    type: NotificationType.newMessage,
    imageUrl: 'https://i.pravatar.cc/80?img=47',
    title: 'juan_pm',
    subtitle: 'Does it come with the charger included?',
    isRead: false,
  ),
  const AppNotification(
    type: NotificationType.soldItem,
    imageUrl: 'https://picsum.photos/seed/headphones4/80/80',
    title: 'Sony WH-1000XM4',
    subtitle: 'Item sold!',
    isRead: false,
  ),
];

// --- View ---

class NotificationsView extends StatelessWidget {
  const NotificationsView({super.key});

  static const _primaryBlue = Color(0xFF1565C0);
  static const _secondaryGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    final unread =
        _sampleNotifications.where((n) => !n.isRead).length;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: _primaryBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text('Notifications',
            style: TextStyle(fontWeight: FontWeight.w600)),
        actions: [
          if (unread > 0)
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: Center(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _secondaryGreen,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text('$unread new',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
                ),
              ),
            ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: _sampleNotifications.length,
        separatorBuilder: (_, __) => const Divider(
            height: 1, indent: 80, endIndent: 16, color: Color(0xFFE0E0E0)),
        itemBuilder: (context, index) {
          final notif = _sampleNotifications[index];
          return notif.type == NotificationType.soldItem
              ? _SoldItemTile(notif: notif)
              : _NewMessageTile(notif: notif);
        },
      ),
    );
  }
}

// --- Sold Item tile ---

class _SoldItemTile extends StatelessWidget {
  final AppNotification notif;
  const _SoldItemTile({required this.notif});

  static const _primaryBlue = Color(0xFF1565C0);
  static const _lightGray = Color(0xFFF5F5F5);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: notif.isRead ? Colors.white : const Color(0xFFE8F0FE),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            notif.imageUrl,
            width: 52,
            height: 52,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 52,
              height: 52,
              color: _lightGray,
              child: const Icon(Icons.image_outlined,
                  color: Colors.grey, size: 24),
            ),
          ),
        ),
        title: Text(
          notif.title,
          style: TextStyle(
              fontWeight:
                  notif.isRead ? FontWeight.normal : FontWeight.w600,
              fontSize: 15,
              color: const Color(0xFF212121)),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF2E7D32),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('Item sold!',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
        trailing: notif.isRead
            ? null
            : Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                    color: _primaryBlue, shape: BoxShape.circle),
              ),
      ),
    );
  }
}

// --- New Message tile ---

class _NewMessageTile extends StatelessWidget {
  final AppNotification notif;
  const _NewMessageTile({required this.notif});

  static const _primaryBlue = Color(0xFF1565C0);
  static const _lightGray = Color(0xFFF5F5F5);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: notif.isRead ? Colors.white : const Color(0xFFE8F0FE),
      child: ListTile(
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        leading: Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: _lightGray,
              backgroundImage: NetworkImage(notif.imageUrl),
              onBackgroundImageError: (_, __) {},
            ),
            Positioned(
              bottom: 0,
              right: -2,
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: const BoxDecoration(
                    color: Colors.white, shape: BoxShape.circle),
                child: const Icon(Icons.chat_bubble_rounded,
                    size: 12, color: _primaryBlue),
              ),
            ),
          ],
        ),
        title: Text(
          notif.title,
          style: TextStyle(
              fontWeight:
                  notif.isRead ? FontWeight.normal : FontWeight.w600,
              fontSize: 15,
              color: const Color(0xFF212121)),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 3),
          child: Text(
            notif.subtitle,
            style: const TextStyle(fontSize: 13, color: Colors.grey),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        trailing: notif.isRead
            ? null
            : Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                    color: _primaryBlue, shape: BoxShape.circle),
              ),
      ),
    );
  }
}


