// import 'package:flutter/material.dart';
// import '../widgets/sidebar.dart';
// import '../widgets/topbar.dart';
//
// class AdminLayout extends StatefulWidget {
//   final Widget child;
//
//   const AdminLayout({super.key, required this.child});
//
//   @override
//   State<AdminLayout> createState() => _AdminLayoutState();
// }
//
// class _AdminLayoutState extends State<AdminLayout> {
//   bool isSidebarOpen = true;
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final isTablet = width < 1100;
//
//     if (isTablet) {
//       isSidebarOpen = false;
//     }
//
//     return Scaffold(
//       drawer: isTablet ? const Drawer(child: Sidebar()) : null,
//       body: Row(
//         children: [
//           if (!isTablet) SizedBox(width: 240, child: Sidebar()),
//           Expanded(
//             child: Column(
//               children: [
//                 TopBar(showMenu: isTablet),
//                 Expanded(
//                   child: Padding(
//                     padding: const EdgeInsets.all(24),
//                     child: widget.child,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import '../widgets/sidebar.dart';
import '../widgets/topbar.dart';

class AdminLayout extends StatefulWidget {
  final Widget child;

  const AdminLayout({super.key, required this.child});

  @override
  State<AdminLayout> createState() => _AdminLayoutState();
}

class _AdminLayoutState extends State<AdminLayout> {
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isTablet = width < 1100;

    return Scaffold(
      drawer: isTablet ? const Drawer(child: Sidebar()) : null,
      body: Row(
        children: [
          /// SIDEBAR
          if (!isTablet) const SizedBox(width: 240, child: Sidebar()),

          /// MAIN CONTENT
          Expanded(
            child: Column(
              children: [
                /// TOPBAR
                TopBar(showMenu: isTablet),

                /// CONTENT AREA (FIXED HERE)
                Expanded(
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    child: widget.child,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
