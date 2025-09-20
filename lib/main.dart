// Name:Adi Nair

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int counter = 0;
  bool showFirstImage = true;
  bool isDark = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDark ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: const Text("CW1 App"),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Counter: $counter",
                style: const TextStyle(fontSize: 24),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    counter++;
                  });
                },
                child: const Text("Increment"),
              ),

              const SizedBox(height: 40),

              AnimatedSwitcher(
                duration: const Duration(seconds: 1),
                child: showFirstImage
                    ? Image.network(
                        "https://s2.coinmarketcap.com/static/img/coins/200x200/1027.png", 
                        key: const ValueKey(1),
                        width: 200,
                      )
                    : Image.network(
                        "https://s2.coinmarketcap.com/static/img/coins/200x200/1.png", 
                        key: const ValueKey(2),
                        width: 200,
                      ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    showFirstImage = !showFirstImage;
                  });
                },
                child: const Text("Toggle Image"),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {
                  setState(() {
                    isDark = !isDark;
                  });
                },
                child: const Text("Toggle Theme"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
