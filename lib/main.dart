import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Screen1(),
    );
  }
}

// 1. EKRAN
class Screen1 extends StatelessWidget {
  const Screen1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),

          const Text(
            "1. Пожалуйста, избавьтесь от вируса, это может быть незаконно",
            style: TextStyle(color: Colors.white, fontSize: 20),
          ),

          const SizedBox(height: 40),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Screen2()),
              );
            },
            child: const Text(
              "Найдите друзей (пожалуйста, не найдите)",
              style: TextStyle(color: Colors.black),
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }
}

// 2. EKRAN (GERİ TUŞLU)
class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        automaticallyImplyLeading: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Spacer(),

          const Text(
            "Это может быть опасно!",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),

          const SizedBox(height: 20),

          const Text(
            "Ты уверен?",
            style: TextStyle(color: Colors.white, fontSize: 22),
          ),

          const SizedBox(height: 40),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Screen3()),
              );
            },
            child: const Text(
              "Сделай это в любом случае",
              style: TextStyle(color: Colors.black),
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }
}

// 3. EKRAN (LOCAL IMAGE)
class Screen3 extends StatelessWidget {
  const Screen3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Image.asset(
            "assets/image.png",
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}