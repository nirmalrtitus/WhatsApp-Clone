import 'package:flutter/material.dart';
import 'chat_list_page.dart';
import 'placeholder_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static const List<String> _titles = [
    ' WhatsApp Clone',
    ' Updates',
    ' Communities',
    ' Calls',
  ];

  static const List<Widget> _pages = [
    ChatListPage(),
    PlaceholderPage(title: 'Updates'),
    PlaceholderPage(title: 'Communities'),
    PlaceholderPage(title: 'Calls'),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget? _buildFAB() {
    switch (_selectedIndex) {
      case 0:
        return FloatingActionButton(
          onPressed: () => print("New chat"),
          backgroundColor: Colors.blue,
          child: const Icon(Icons.message),
        );
      case 1:
        return FloatingActionButton(
          onPressed: () => print("Open camera"),
          backgroundColor: Colors.blue,
          child: const Icon(Icons.camera_alt),
        );
      case 2:
        return FloatingActionButton(
          onPressed: () => print("Add community"),
          backgroundColor: Colors.blue,
          child: const Icon(Icons.add),
        );
      case 3:
        return FloatingActionButton(
          onPressed: () => print("Start call"),
          backgroundColor: Colors.blue,
          child: const Icon(Icons.call),
        );
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        titleSpacing: 0,
        title: Row(
          children: [
            Text(
              _titles[_selectedIndex],
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const Spacer(),
            IconButton(
              icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
              onPressed: () {},
            ),
            const SizedBox(width: 20),
            IconButton(
              icon: const Icon(Icons.search_outlined, color: Colors.white),
              onPressed: () {},
            ),
            const SizedBox(width: 16),
            IconButton(
              icon: const Icon(Icons.more_vert, color: Colors.white),
              onPressed: () {},
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.all(8),
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: TextField(
              decoration: const InputDecoration(
                icon: Icon(Icons.search, color: Colors.grey),
                hintText: 'Search',
                border: InputBorder.none,
              ),
              onChanged: (value) => print("Searching: $value"),
            ),
          ),
          Expanded(child: _pages[_selectedIndex]),
        ],
      ),
      floatingActionButton: _buildFAB(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.update), label: 'Updates'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Communities'),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Calls'),
        ],
      ),
    );
  }
}
