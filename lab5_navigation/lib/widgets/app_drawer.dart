import 'package:flutter/material.dart';

import '../screens/about_screen.dart';

const Color _green = Color(0xFF246B45);
const Color _lightGreen = Color(0xFFE6F2EA);

enum AppDestination { home, about }

/// Navigation drawer shared by Home and About.
///
/// Route design: ONE root Navigator with plain MaterialPageRoute routes.
/// - Home is the first route; "Home" pops back to it.
/// - About is a distinct route pushed on top of Home.
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.current});

  final AppDestination current;

  void _goHome(BuildContext context) {
    final NavigatorState navigator = Navigator.of(context);
    navigator.pop(); // close the drawer
    navigator.popUntil((Route<dynamic> route) => route.isFirst);
  }

  void _goAbout(BuildContext context) {
    final NavigatorState navigator = Navigator.of(context);
    navigator.pop(); // close the drawer
    if (current != AppDestination.about) {
      navigator.push(
        MaterialPageRoute<void>(
          builder: (BuildContext context) => const AboutScreen(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          Container(
            height: 120,
            color: _green,
            padding: const EdgeInsets.all(16),
            alignment: Alignment.bottomLeft,
            child: const Text(
              'Menu',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            selected: current == AppDestination.home,
            selectedColor: _green,
            selectedTileColor: _lightGreen,
            onTap: () => _goHome(context),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            selected: current == AppDestination.about,
            selectedColor: _green,
            selectedTileColor: _lightGreen,
            onTap: () => _goAbout(context),
          ),
        ],
      ),
    );
  }
}