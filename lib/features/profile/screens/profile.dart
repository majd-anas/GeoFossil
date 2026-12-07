import 'package:flutter/material.dart';
import 'package:geo_fossil/features/Registratiton/screens/login.dart';
import 'package:geo_fossil/features/exploration/screens/exploratinon.dart';
import 'package:geo_fossil/features/library/screens/saved.dart';

const green = Color(0xFF2E3D2F);
const background = Color(0xFFF7F6F2);
const font = "serif";

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    // const green = Color(0xFF2E3D2F);
    // const background = Color(0xFFF7F6F2);
    return Scaffold(
      backgroundColor: background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(5),
          child: Column(
            spacing: 10,
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.all(20),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: green, width: 1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  spacing: 5,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          children: [
                            Text(
                              "My Profile",
                              style: TextStyle(fontSize: 30, fontFamily: font),
                            ),
                            Text(
                              "Majd Anas",
                              style: TextStyle(fontSize: 20, fontFamily: font),
                            ),
                            Text(
                              "Majdanas2004@gmail.com",
                              style: TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                        Icon(Icons.person, size: 100, color: green),
                      ],
                    ),
                  ],
                ),
              ),

              Container(
                padding: EdgeInsets.all(10),

                decoration: BoxDecoration(
                  color: const Color.fromARGB(100, 137, 168, 127),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: DefaultTextStyle(
                  style: TextStyle(color: green, fontSize: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(
                        children: [
                          textWithSize("6", 40),
                          textWithSize("saved records", 15),
                        ],
                      ),
                      Column(
                        children: [
                          textWithSize("2", 40),
                          textWithSize("Notes", 15),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox.fromSize(size: Size(0, 12)),
                  Text(
                    "Account information",
                    style: TextStyle(fontFamily: font, fontSize: 25),
                  ),
                  SizedBox.fromSize(size: Size(12, 12)),
                  ListTile(
                    leading: Icon(Icons.email),
                    trailing: Icon(Icons.arrow_right),
                    title: Text("email"),
                    tileColor: const Color.fromARGB(100, 137, 168, 127),
                    shape: Border.all(color: green, width: 1),
                    focusColor: green,
                  ),
                ],
              ),
              TextButton(
                style: TextButton.styleFrom(
                  side: BorderSide(color: background),
                ),
                onPressed: () => {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => Login()),
                    (route) => false,
                  ),
                },
                child: Text(
                  "Sign out",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 88, 109, 89),
                    fontSize: 18,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: background,
        selectedIconTheme: IconThemeData(color: green),
        fixedColor: green,
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Exploratinon()),
            );
          } else if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const Saved()),
            );
          } else if (index == 2) {}
        },
        selectedLabelStyle: TextStyle(fontWeight: FontWeight(500)),
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.map_outlined),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bookmark_border_outlined),
            label: "Saved",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_4_outlined),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

Text textWithSize(String t, double size) {
  return Text(t, style: TextStyle(fontSize: size));
}
