import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TopBar extends StatelessWidget {
  final bool showMenu;

  const TopBar({super.key, this.showMenu = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xffE5E7EB))),
      ),
      child: Row(
        children: [
          if (showMenu)
            IconButton(
              icon: const Icon(Icons.menu),
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          Expanded(
            child: Text(
              "Hello, Jon Doe",
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == "logout") {
                context.go('/login');
              }
            },
            child: const Row(
              children: [
                CircleAvatar(radius: 18, child: Icon(Icons.person, size: 18)),
                SizedBox(width: 10),
                Text("Admin User"),
                Icon(Icons.arrow_drop_down),
              ],
            ),
            itemBuilder: (context) => const [
              PopupMenuItem(value: "logout", child: Text("Logout")),
            ],
          ),
        ],
      ),
    );
  }
}
