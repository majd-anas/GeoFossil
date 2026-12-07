import 'package:flutter/material.dart';
import 'package:geo_fossil/features/Registratiton/widgets/signContainer.dart';

class LoignInContainer extends StatelessWidget {
  new({super.key});
  Color green = Color(0xFF2E3D2F);
  Color background = Color(0xFFF7F6F2);
  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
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
                  MaterialPageRoute(builder: (context) => SignUpcontainer()),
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
    );
  }
}
