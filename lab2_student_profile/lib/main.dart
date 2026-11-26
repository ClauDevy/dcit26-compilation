import 'package:flutter/material.dart';

const Color _green = Color(0xFF246B45);
const Color _lightGreen = Color(0xFFE6F2EA);
const Color _avatarGreen = Color(0xFFBBDCC6);

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: _green),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: _green,
          foregroundColor: Colors.white,
          scrolledUnderElevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      home: const StudentProfileScreen(),
    );
  }
}

class StudentProfileScreen extends StatelessWidget {
  const StudentProfileScreen({super.key});

  // Sample values: replace these with your own appropriate details.
  static const String _name = 'Juan Dela Cruz';
  static const String _age = '20';
  static const String _course = 'BSCS / 3 - 1';
  static const String _about =
      'I am a curious student who enjoys building mobile apps and solving '
      'problems with code. I am learning Flutter and Dart in DCIT 26.';
  static const String _achievements =
      'Dean\'s Lister, 1st Semester\n'
      'Completed the Flutter lab series';
  static const String _skills =
      'Dart, Flutter, Git & GitHub, Problem solving, Teamwork';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Student Profile')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const <Widget>[
              _HeaderCard(name: _name, course: 'BSCS \u2022 3 - 1'),
              SizedBox(height: 24),
              _Field(label: 'Name', value: _name),
              _Field(label: 'Age', value: _age),
              _Field(label: 'Course / Year / Section', value: _course),
              _Field(label: 'About me', value: _about),
              _Field(label: 'Achievements', value: _achievements),
              _Field(label: 'Skills', value: _skills),
            ],
          ),
        ),
      ),
    );
  }
}

/// Light-green rounded card with the avatar, name and course.
class _HeaderCard extends StatelessWidget {
  const _HeaderCard({required this.name, required this.course});

  final String name;
  final String course;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: _lightGreen,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: _avatarGreen,
              shape: BoxShape.circle,
              border: Border.all(color: _green, width: 2),
            ),
            child: const Icon(Icons.person, color: _green, size: 34),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  course,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(0xFF616161),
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

/// Plain field: bold green label with the value underneath.
class _Field extends StatelessWidget {
  const _Field({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: _green,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}