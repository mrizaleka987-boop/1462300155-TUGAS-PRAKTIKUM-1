import 'package:flutter/material.dart';
import 'praktikum1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome to',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const Text('PRAKTIKUM PAB 2023', style: TextStyle(fontSize: 18)),

            const SizedBox(height: 40),

            const Text(
              '1462300155',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            Image.network(
              'https://cdn-icons-png.flaticon.com/512/4140/4140048.png',
              height: 220,
            ),

            const SizedBox(height: 30),

            const Text(
              'Muhammad Rizal Eka Saputra',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 50),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const Praktikum1Page(),
                  ),
                );
              },
              child: const Text('Masuk', style: TextStyle(fontSize: 24)),
            ),
          ],
        ),
      ),
    );
  }
}
