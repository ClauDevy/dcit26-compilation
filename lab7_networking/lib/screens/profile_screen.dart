import 'package:flutter/material.dart';

import '../models/random_user.dart';
import '../widgets/user_avatar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.user});

  final RandomUser user;

  static String _date(DateTime? value) {
    if (value == null) return '';
    final DateTime d = value.toLocal();
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.year}-${two(d.month)}-${two(d.day)}';
  }

  /// Joins the non-empty parts; shows a dash when everything is missing.
  static String _join(List<String> parts, [String separator = ', ']) {
    final String text =
        parts.where((String p) => p.isNotEmpty).join(separator);
    return text.isEmpty ? '\u2014' : text;
  }

  static String _orDash(String value) => value.isEmpty ? '\u2014' : value;

  @override
  Widget build(BuildContext context) {
    final List<MapEntry<String, String>> lines = <MapEntry<String, String>>[
      MapEntry<String, String>('Name', _orDash(user.fullName)),
      MapEntry<String, String>('Gender', _orDash(user.gender)),
      MapEntry<String, String>(
        'Username / UUID',
        _join(<String>[user.username, user.uuid], ' / '),
      ),
      MapEntry<String, String>(
        'Location',
        _join(<String>[user.street, user.city, user.state, user.country]),
      ),
      MapEntry<String, String>(
        'Postcode / timezone',
        _join(<String>[user.postcode, user.timezone], ' / '),
      ),
      MapEntry<String, String>('Email', _orDash(user.email)),
      MapEntry<String, String>(
        'DOB / age',
        _join(
          <String>[_date(user.dob), user.age == null ? '' : '${user.age}'],
          ' / ',
        ),
      ),
      MapEntry<String, String>('Registration date', _join(<String>[_date(user.registered)])),
      MapEntry<String, String>(
        'Phone / cell',
        _join(<String>[user.phone, user.cell], ' / '),
      ),
      MapEntry<String, String>(
        'ID / nationality',
        _join(
          <String>[
            _join(<String>[user.idName, user.idValue], ' '),
            user.nationality,
          ],
          ' / ',
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(28, 28, 28, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Center(child: UserAvatar(url: user.pictureLarge, size: 100)),
              const SizedBox(height: 22),
              ...lines.map(
                (MapEntry<String, String> line) => Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text.rich(
                    TextSpan(
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: Colors.black87,
                      ),
                      children: <InlineSpan>[
                        TextSpan(
                          text: '${line.key}: ',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        TextSpan(text: line.value),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Generated sample data, not a real person',
                style: TextStyle(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF757575),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}