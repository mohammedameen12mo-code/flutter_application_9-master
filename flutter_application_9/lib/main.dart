import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My CV',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Roboto',
      ),
      home: const CVPage(),
    );
  }
}

class CVPage extends StatelessWidget {
  const CVPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section
            _buildHeader(),
            
            // Main Content
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAboutSection(),
                  const SizedBox(height: 30),
                  _buildSkillsSection(),
                  const SizedBox(height: 30),
                  _buildLanguagesSection(),
                  const SizedBox(height: 30),
                  _buildContactSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade700, Colors.blue.shade400],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
      child: Column(
        children: [
          CircleAvatar(
            radius: 60,
            backgroundColor: Colors.white,
            child: Icon(
              Icons.person,
              size: 80,
              color: Colors.blue.shade700,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'محمد أمين عسيلة',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'مطور Flutter | مصمم تطبيقات',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutSection() {
    return _buildSection(
      title: 'نبذة عني',
      icon: Icons.person_outline,
      child: const Text(
        'مطور متحمس بخبرة في تطوير تطبيقات الموبايل باستخدام Flutter. '
        'شغوف بإنشاء تجارب مستخدم سلسة وجميلة. أسعى دائماً لتعلم التقنيات الحديثة وتطوير مهاراتي.',
        style: TextStyle(fontSize: 16, height: 1.5),
      ),
    );
  }

  Widget _buildSkillsSection() {
    return _buildSection(
      title: 'المهارات التقنية',
      icon: Icons.code,
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        children: [
          _buildSkillChip('Flutter', Colors.blue),
          _buildSkillChip('Dart', Colors.teal),
          _buildSkillChip('Firebase', Colors.orange),
          _buildSkillChip('REST APIs', Colors.green),
          _buildSkillChip('Git', Colors.red),
          _buildSkillChip('State Management', Colors.purple),
          _buildSkillChip('UI/UX Design', Colors.pink),
          _buildSkillChip('SQLite', Colors.indigo),
        ],
      ),
    );
  }

  Widget _buildLanguagesSection() {
    return _buildSection(
      title: 'اللغات',
      icon: Icons.language,
      child: Column(
        children: [
          _buildLanguageBar('العربية', 1.0),
          const SizedBox(height: 12),
          _buildLanguageBar('الإنجليزية', 0.85),
        ],
      ),
    );
  }

  Widget _buildContactSection() {
    return _buildSection(
      title: 'معلومات التواصل',
      icon: Icons.contact_mail_outlined,
      child: Column(
        children: [
          _buildContactItem(Icons.email, 'email@example.com'),
          const SizedBox(height: 10),
          _buildContactItem(Icons.phone, '+967 771864735'),
          const SizedBox(height: 10),
          _buildContactItem(Icons.location_on, 'اليمن'),
          const SizedBox(height: 10),
          _buildContactItem(Icons.language, 'github.com/username'),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: Colors.blue.shade700, size: 28),
            const SizedBox(width: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.blue.shade700,
              ),
            ),
          ],
        ),
        const SizedBox(height: 15),
        child,
      ],
    );
  }

  Widget _buildSkillChip(String skill, Color color) {
    return Chip(
      label: Text(
        skill,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: color,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }

  Widget _buildLanguageBar(String language, double level) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          language,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        const SizedBox(height: 5),
        LinearProgressIndicator(
          value: level,
          backgroundColor: Colors.grey.shade300,
          valueColor: AlwaysStoppedAnimation<Color>(Colors.blue.shade700),
          minHeight: 8,
        ),
      ],
    );
  }

  Widget _buildContactItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.blue.shade700, size: 20),
        const SizedBox(width: 10),
        Text(text, style: const TextStyle(fontSize: 16)),
      ],
    );
  }
}