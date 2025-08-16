import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
          title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.storefront)),
            title: Text('My Demo Restaurant'),
            subtitle: Text('Fast casual • Indiranagar, Bengaluru'),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.timer_outlined),
            title: Text('Avg. prep time'),
            subtitle: Text('25–35 mins'),
          ),
          ListTile(
            leading: Icon(Icons.star_rate_rounded),
            title: Text('Rating'),
            subtitle: Text('4.3'),
          ),
        ],
      ),
    );
  }
}
