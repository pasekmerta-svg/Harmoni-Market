import '../models/chat_models.dart';

class ChatDummyData {
  static final List<ConversationModel> conversations = [
    const ConversationModel(
      id: 'conv-1',
      peerName: 'Rizky Pratama',
      peerInitial: 'R',
      listingTitle: 'Buku Kalkulus Edisi 8',
      listingPrice: 'Rp 45.000',
      lastMessage: 'Oke, saya tunggu di perpustakaan ya',
      lastMessageTime: '10:24',
      unreadCount: 2,
    ),
    const ConversationModel(
      id: 'conv-2',
      peerName: 'Sari Wulandari',
      peerInitial: 'S',
      listingTitle: 'Laptop Bekas i5 Gen 8',
      listingPrice: 'Rp 3.200.000',
      lastMessage: 'Laptopnya masih ada, boleh nego?',
      lastMessageTime: 'Kemarin',
      unreadCount: 0,
    ),
    const ConversationModel(
      id: 'conv-3',
      peerName: 'Adit Saputra',
      peerInitial: 'A',
      listingTitle: 'Rak Buku Kayu Lipat',
      listingPrice: 'Rp 150.000',
      lastMessage: 'Terima kasih, transaksinya lancar',
      lastMessageTime: 'Senin',
      unreadCount: 0,
    ),
  ];

  static final Map<String, List<MessageModel>> messagesByConversation = {
    'conv-1': [
      const MessageModel(
        id: 'm1',
        conversationId: 'conv-1',
        text: 'Bukunya masih ada, kak?',
        time: '10:20',
        isMe: false,
        isRead: true,
      ),
      const MessageModel(
        id: 'm2',
        conversationId: 'conv-1',
        text: 'Masih ada. Bisa COD di perpustakaan jam 10?',
        time: '10:22',
        isMe: true,
        isRead: true,
      ),
      const MessageModel(
        id: 'm3',
        conversationId: 'conv-1',
        text: 'Bisa. Nego jadi Rp 40.000 gimana?',
        time: '10:24',
        isMe: true,
        isRead: true,
      ),
    ],
    'conv-2': [
      const MessageModel(
        id: 'm4',
        conversationId: 'conv-2',
        text: 'Laptopnya masih ada, boleh nego?',
        time: 'Kemarin',
        isMe: false,
        isRead: true,
      ),
    ],
    'conv-3': [
      const MessageModel(
        id: 'm5',
        conversationId: 'conv-3',
        text: 'Terima kasih, transaksinya lancar',
        time: 'Senin',
        isMe: false,
        isRead: true,
      ),
    ],
  };

  static final List<NotificationModel> notifications = [
    NotificationModel(
      id: 'n1',
      title: 'Rizky mengirim pesan baru',
      subtitle: 'Oke, saya tunggu di perpustakaan ya',
      time: '10 menit lalu',
      initial: 'R',
      conversationId: 'conv-1',
      isRead: false,
    ),
    NotificationModel(
      id: 'n2',
      title: 'Sari menanyakan barangmu',
      subtitle: 'Laptopnya masih ada, boleh nego?',
      time: 'Kemarin',
      initial: 'S',
      conversationId: 'conv-2',
      isRead: false,
    ),
    NotificationModel(
      id: 'n3',
      title: 'Iklanmu sudah ditinjau',
      subtitle: 'Rak Buku Kayu Lipat sekarang tampil di beranda.',
      time: 'Senin',
      initial: '!',
      conversationId: null,
      isRead: true,
    ),
  ];
}
