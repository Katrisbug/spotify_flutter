import 'dart:async';
import 'package:flutter/material.dart';
import 'get_start_page.dart';

class LoadPage extends StatefulWidget {
  const LoadPage({super.key});

  @override
  State<LoadPage> createState() => _LoadPageState();
}

class _LoadPageState extends State<LoadPage> {

  @override
  void initState() {
    super.initState();

    // TEMPO DA TELA
    Timer(
      const Duration(seconds: 5),

      () {
        Navigator.pushReplacement(
          context,

          MaterialPageRoute(
            builder: (context) => const GetStartPage(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              "assets/logo.png",
              width: 220,
              height: 50,
            ),
          ),
        ],
      ),
    );
  }
}