import 'package:flutter/material.dart';
import 'package:spotify/ui/get_start_page.dart';
import 'package:spotify/ui/home_page.dart';

class ChooseModePage extends StatelessWidget {
  const ChooseModePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/cantora.png"),
            fit: BoxFit.cover,

            colorFilter: ColorFilter.mode(
              Colors.black54,
              BlendMode.darken,
            ),
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(25),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                // LOGO
                Padding(
                  padding: const EdgeInsets.only(top: 10),

                  child: Image.asset(
                    "assets/logo.png",
                    width: 180,
                  ),
                ),

                // CONTEÚDO
                Column(
                  children: [

                    const Text(
                      "Choose Mode",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.normal,
                      ),
                    ),

                    const SizedBox(height: 40),

                    // BOTÕES DE MODO
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [

                        // DARK MODE
                        Column(
                          children: [

                            Container(
                              width: 70,
                              height: 70,

                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(35),
                              ),

                              child: IconButton(
                                onPressed: () {},

                                icon: const Icon(
                                  Icons.dark_mode,
                                  color: Colors.white,
                                  size: 35,
                                ),
                              ),
                            ),

                            const Text(
                              "Dark Mode",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(width: 40),

                        // LIGHT MODE
                        Column(
                          children: [

                            Container(
                              width: 70,
                              height: 70,

                              decoration: BoxDecoration(
                                color: Colors.black54,
                                borderRadius: BorderRadius.circular(35),
                              ),

                              child: IconButton(
                                onPressed: () {},

                                icon: const Icon(
                                  Icons.light_mode,
                                  color: Colors.white,
                                  size: 35,
                                ),
                              ),
                            ),

                            const SizedBox(height: 10),

                            const Text(
                              "Light Mode",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 60),

                    SizedBox(
                      width: 400,
                      height: 90,

                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, 
                            MaterialPageRoute
                              (builder: 
                                (context) => const HomePage(),
                              ),
                           );
                           },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF42C83C),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          
                          ),
                        ),

                        child: const Text(
                          "Continue",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
  