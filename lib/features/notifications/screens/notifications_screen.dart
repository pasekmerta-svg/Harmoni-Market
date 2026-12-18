import 'package:flutter/material.dart';
import '../../chat/data/chat_dummy_data.dart';
import '../../chat/models/chat_models.dart';
import '../../chat/screens/chat_room_screen.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  static const Color primaryTeal = Color(0xFF006D67);
  static const Color softTeal = Color(0xFFE0F2F1);

  late List<NotificationModel> _notifications;

  @override
  void initState() {
    super.initState();
    // TODO: Sambungkan ke Supabase Realtime / Push Notification (FCM)
    _notifications = List.from(ChatDummyData.notifications);
  }

  void _markAllAsRead() {
    setState(() {
      for (final notif in _notifications) {
        notif.isRead = true;
      }
    });
  }

  void _handleTap(NotificationModel notif) {
    setState(() {
      notif.isRead = true;
    });

    if (notif.conversationId != null) {
      final conv = ChatDummyData.conversations.firstWhere(
        (c) => c.id == notif.conversationId,
        orElse: () => ChatDummyData.conversations.first,
      );

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => ChatRoomScreen(conversation: conv),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        title: const Text(
          'Notifikasi',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0.5,
        actions: [
          TextButton(
            onPressed: _markAllAsRead,
            child: const Text(
              'Tandai dibaca',
              style: TextStyle(
                color: primaryTeal,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: _notifications.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.notifications_none,
                      size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 12),
                  Text(
                    'Belum ada notifikasi',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            )
          : ListView.separated(
              itemCount: _notifications.length,
              separatorBuilder: (_, __) => Divider(
                height: 1,
                indent: 72,
                color: Colors.grey[200],
              ),
              itemBuilder: (context, index) {
                final notif = _notifications[index];
                final isAlertIcon = notif.initial == '!';

                return ListTile(
                  tileColor: notif.isRead ? Colors.white : softTeal.withOpacity(0.35),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: CircleAvatar(
                    radius: 22,
                    backgroundColor: isAlertIcon ? Colors.amber[100] : softTeal,
                    child: isAlertIcon
                        ? Icon(Icons.info_outline,
                            color: Colors.amber[900], size: 22)
                        : Text(
                            notif.initial,
                            style: const TextStyle(
                              color: primaryTeal,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          notif.title,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: notif.isRead
                                ? FontWeight.w500
                                : FontWeight.bold,
                          ),
                        ),
                      ),
                      if (!notif.isRead)
                        Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.only(left: 8),
                          decoration: const BoxDecoration(
                            color: primaryTeal,
                            shape: BoxShape.circle,
                          ),
                        ),
                    ],
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notif.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[700],
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          notif.time,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey[500],
                          ),
                        ),
                      ],
                    ),
                  ),
                  onTap: () => _handleTap(notif),
                );
              },
            ),
    );
  }
}
