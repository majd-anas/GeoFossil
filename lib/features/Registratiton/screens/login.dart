import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:geo_fossil/features/Registratiton/screens/signin.dart';
import 'package:geo_fossil/features/exploration/screens/exploratinon.dart';

SizedBox verticalArea(double h) => SizedBox(height: h);
SizedBox horizontalArea(double w) => SizedBox(width: w);

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF2E3D2F);
    const background = Color(0xFFF7F6F2);
    // const font = "serif";

    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        backgroundColor: background,
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/Logoshell.svg',
              width: 30,
              height: 30,
            ),
            horizontalArea(5),
            Text("GeoFossil", style: TextStyle(fontSize: 18, color: green)),
          ],
        ),
      ),

      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          spacing: 10,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.directional(
                bottomEnd: Radius.circular(0),
                bottomStart: Radius.circular(0),
                topEnd: Radius.circular(70),
                topStart: Radius.circular(70),
              ),
              child: Align(
                heightFactor: 0.5,
                child: Image.asset(
                  "assets/images/Jurassic Coast.png",
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            // Image.asset("assets/images/Jurassic Coast.png"),
            Text(
              "MILLIONS OF YEARS. A LITTLE CLOSER.",

              style: TextStyle(
                fontFamily: "serif",
                fontSize: 12,
                color: Color(0xFF6B4F38),
              ),
            ),
            Text(
              "Discover the lost world.",
              style: TextStyle(fontFamily: "serif", fontSize: 23),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              spacing: 10,
              children: [
                Expanded(
                  flex: 3,
                  child: ElevatedButton(
                    onPressed: () => {},
                    style: ElevatedButton.styleFrom(backgroundColor: green),
                    child: Text(
                      textAlign: TextAlign.start,
                      "Create an account",
                      style: TextStyle(color: background),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: background,
                      side: BorderSide(color: green),
                    ),
                    onPressed: () => {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Signin()),
                      ),
                    },
                    child: Text("Sign in", style: TextStyle(color: green)),
                  ),
                ),
              ],
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: green, width: 1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 10,
                  children: [
                    Text("Create an account"),
                    TextField(
                      decoration: InputDecoration(
                        labelText: "Email",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      decoration: InputDecoration(
                        labelText: "Username",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    TextField(
                      obscureText: true,
                      decoration: InputDecoration(
                        labelText: "Password",
                        border: OutlineInputBorder(),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Exploratinon(),
                          ),
                        ),
                      },
                      style: ElevatedButton.styleFrom(backgroundColor: green),
                      child: Text(
                        textAlign: TextAlign.start,
                        "Create an account",
                        style: TextStyle(color: background),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
