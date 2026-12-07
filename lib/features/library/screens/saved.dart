import 'package:flutter/material.dart';
import 'package:geo_fossil/features/exploration/screens/exploratinon.dart';
import 'package:geo_fossil/features/profile/screens/profile.dart';

const green = Color(0xFF2E3D2F);
const background = Color(0xFFF7F6F2);

class Saved extends StatelessWidget {
  const Saved({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        automaticallyImplyLeading: false,
        title: const Text(
          "My discoveries",
          style: TextStyle(color: green, fontFamily: "serif"),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Your saved fossils and collections",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 25),

          const Text(
            "Collections",
            style: TextStyle(
              color: green,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.folder_outlined, color: green),
            title: Text("Jurassic Coast"),
            subtitle: Text("3 records"),
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.folder_outlined, color: green),
            title: Text("Ancient oceans"),
            subtitle: Text("2 records"),
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.folder_outlined, color: green),
            title: Text("To identify"),
            subtitle: Text("1 record"),
          ),

          const Divider(),
          const SizedBox(height: 20),

          const Text(
            "Recently saved",
            style: TextStyle(
              color: green,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.bookmark, color: green),
            title: Text("Promicroceras"),
            subtitle: Text("Ammonite · Early Jurassic\nJurassic Coast"),
            isThreeLine: true,
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.bookmark, color: green),
            title: Text("Belemnite"),
            subtitle: Text("Early Jurassic\nJurassic Coast"),
            isThreeLine: true,
          ),
          const ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.bookmark, color: green),
            title: Text("Sea lily"),
            subtitle: Text("Crinoid · Early Jurassic\nAncient oceans"),
            isThreeLine: true,
          ),
        ],
      ),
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
