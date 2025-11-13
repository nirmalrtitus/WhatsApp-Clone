import 'package:flutter/material.dart';
import 'chat_data.dart';
import 'chat_detail_page.dart';

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  final List<ChatData> chatListItems = const [
    ChatData(chatId: '1', name: 'Alice', message: 'Hey there!'),
    ChatData(chatId: '2', name: 'Bob', message: 'How are you?'),
    ChatData(chatId: '3', name: 'Charlie', message: 'Let\'s meet tomorrow.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: ListView.builder(
        itemCount: chatListItems.length + 2,
        itemBuilder: (context, index) {
          if (index == 0) return const SizedBox(height: 4);
          if (index == chatListItems.length + 1) return const SizedBox(height: 75);

          final chatData = chatListItems[index - 1];
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(chatData.name),
            subtitle: Text(chatData.message),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ChatDetailPage(name: chatData.name),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
