import 'package:flutter/material.dart';
import 'package:geo_fossil/features/Registratiton/widgets/loginContainer.dart';
import 'package:geo_fossil/features/exploration/screens/exploratinon.dart';

class SignUpcontainer extends StatelessWidget {
  const new({super.key});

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
            const Text("Sign in"),
            const TextField(
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(),
              ),
            ),
            const TextField(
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
                  MaterialPageRoute(builder: (context) => LoignInContainer()),
                ),
              },
              style: ElevatedButton.styleFrom(backgroundColor: green),
              child: const Text(
                textAlign: TextAlign.start,
                "Sign in",
                style: TextStyle(color: background),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
