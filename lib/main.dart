import 'package:flutter/material.dart';

import 'testing.dart';

void main() {
  runApp(const GeoFossilApp());
}

class GeoFossilApp extends StatelessWidget {
  const GeoFossilApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Testing(),
    );
  }
}
