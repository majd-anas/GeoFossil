import 'package:flutter/material.dart';
import 'package:geo_fossil/features/exploration/screens/exploratinon.dart';
import 'package:geo_fossil/features/profile/screens/profile.dart';

const green = Color(0xFF2E3D2F);
const background = Color(0xFFF7F6F2);

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool _soundSwitch = false;
  bool _locationSwitch = false;
  bool _iconSwitch = false;
  bool? _notifications = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,

      // App Bar
      appBar: AppBar(
        backgroundColor: background,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          "User Settings",
          style: TextStyle(color: green, fontFamily: "serif"),
        ),
      ),

      // Settings Body
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 25),

          const Text(
            "General",
            style: TextStyle(
              color: green,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          // Sound Setting
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.multitrack_audio_rounded, color: green),
            title: const Text("Sound"),
            trailing: Switch(
              value: _soundSwitch,
              activeColor: green,
              onChanged: (value) {
                setState(() {
                  _soundSwitch = value;
                });
              },
            ),
          ),

          // Location Setting
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.location_on, color: green),
            title: const Text("Location"),
            trailing: Switch(
              value: _locationSwitch,
              activeColor: green,
              onChanged: (value) {
                setState(() {
                  _locationSwitch = value;
                });
              },
            ),
          ),

          // Fossil Icons Setting
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.adb_sharp, color: green),
            title: const Text("Show Fossil icons on map"),
            trailing: Switch(
              value: _iconSwitch,
              activeColor: green,
              onChanged: (value) {
                setState(() {
                  _iconSwitch = value;
                });
              },
            ),
          ),

          const Divider(),

          const SizedBox(height: 20),
          // Fossil Icons Setting
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.notification_add_outlined, color: green),
            title: const Text(
              "Receive notifications when within 5km of a fossil?",
            ),
            trailing: Checkbox(
              value: _notifications,
              activeColor: green,
              onChanged: (value) {
                setState(() {
                  _notifications = value;
                });
              },
            ),
          ),
        ],
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        backgroundColor: background,
        selectedItemColor: green,
        unselectedItemColor: Colors.grey,

        onTap: (index) {
          if (index == 0) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Exploratinon()),
            );
          } else if (index == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const Profile()),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border_outlined),
            label: "Saved",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
