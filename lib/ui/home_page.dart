import 'package:flutter/material.dart';
import 'package:spotify/ui/choose_mode_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  backgroundColor: const Color(0xffF2F2F2),

  body: Container(
    width: double.infinity,
    height: 170,

    decoration: BoxDecoration(
      color: const Color(0xFF42C83C),
      borderRadius: BorderRadius.circular(30),
    ),

    child: Row(
      children: [

        Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              const Text(
                "New Album",
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Happier Than\nEver",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                "Billie Eilish",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),

        Expanded(
          child: ClipRRect(
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),

            child: Image.asset(
              "assets/billie.png",
              fit: BoxFit.cover,
              height: double.infinity,
            ),
          ),
        ),
      ],
    ),
  ),
);
  }
}
