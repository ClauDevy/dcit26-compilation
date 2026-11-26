import 'package:flutter/material.dart';

import '../models/random_user.dart';
import '../services/user_service.dart';
import '../widgets/user_avatar.dart';
import 'profile_screen.dart';

const Color _green = Color(0xFF246B45);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  RandomUser? _user;
  String? _error;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    // Request once when the screen starts (never inside build()).
    _loadUser();
  }

  Future<void> _loadUser() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final RandomUser user = await UserService.fetchUser();
      if (!mounted) return;
      setState(() {
        _user = user;
        _loading = false;
      });
    } on UserServiceException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _loading = false;
      });
    }
  }

  void _openProfile(RandomUser user) {
    // Pass the exact user currently shown; the Profile screen never refetches.
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => ProfileScreen(user: user),
      ),
    );
  }

  Widget _greenButton(String label, VoidCallback onPressed) {
    return SizedBox(
      width: 220,
      height: 44,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: _green,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        child: Text(label),
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          CircularProgressIndicator(color: _green),
          SizedBox(height: 16),
          Text('Loading user...'),
        ],
      );
    }

    if (_error != null) {
      return Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const Icon(Icons.error_outline, size: 56, color: Colors.red),
          const SizedBox(height: 12),
          Text(_error!, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          _greenButton('RETRY', _loadUser),
        ],
      );
    }

    final RandomUser? user = _user;
    if (user == null) {
      return const Text('No user loaded yet.');
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        InkWell(
          customBorder: const CircleBorder(),
          onTap: () => _openProfile(user),
          child: UserAvatar(url: user.pictureLarge, size: 120),
        ),
        const SizedBox(height: 22),
        Text(
          user.fullName,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1B3A2A),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          user.email,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 11, color: Color(0xFF757575)),
        ),
        const SizedBox(height: 28),
        _greenButton('NEW USER', _loadUser),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Random User')),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: _buildBody(),
          ),
        ),
      ),
    );
  }
}