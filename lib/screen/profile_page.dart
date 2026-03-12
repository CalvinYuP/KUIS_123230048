import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String username;
  const ProfilePage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Page')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          Center(
            child: CircleAvatar(
              radius: 50,
              backgroundColor: Colors.deepPurpleAccent,
              child: Text(
                username.isNotEmpty ? username[0].toUpperCase() : '?',
                style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 24),

          _InfoTile(icon: Icons.person, label: 'Nama', value: 'Calvin Yudha Pratama'),
          _InfoTile(icon: Icons.badge, label: 'NIM', value: '123230048'),
          _InfoTile(icon: Icons.account_circle, label: 'Username', value: username),
          _InfoTile(icon: Icons.school, label: 'Jurusan', value: 'Teknik Informatika'),
          _InfoTile(icon: Icons.calendar_month, label: 'Angkatan', value: '2023'),
          _InfoTile(
            icon: Icons.star,
            label: 'Hobi',
            value: 'Scroll Tiktok, Scroll IG',
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurpleAccent),
      title: Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      subtitle: Text(value, style: const TextStyle(color: Colors.white, fontSize: 15)),
    );
  }
}
