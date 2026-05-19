import 'package:flutter/material.dart';
import 'package:spotify/ui/choose_mode_page.dart';

class GetStartPage extends StatelessWidget {
  const GetStartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/ariana.jpg"),
            fit: BoxFit.cover,

            colorFilter: ColorFilter.mode(
              Colors.black54,
              BlendMode.darken,
            ),
          ),
        ),

        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(25), // adiciona um espaçamento interno de 25 pixels em todos os lados

            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,

              children: [

                // LOGO
                Padding(
                  padding: const EdgeInsets.only(top: 10), //espaçamento apenas em cima

                  child: Image.asset(
                    "assets/logo.png",
                    width: 180,
                  ),
                ),

                // TEXTO + BOTÃO
                Column(
                  children: [

                    const Text(
                      "Enjoy Listening To Music",
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Sagittis enim purus sed phasellus. Cursus ornare id scelerisque aliquam.",
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 17,
                      ),
                    ),

                    const SizedBox(height: 40),

                    SizedBox(
                      width: 400,
                      height: 90,

                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, 
                            MaterialPageRoute
                              (builder: 
                                (context) => const ChooseModePage(),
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
                          "Get Started",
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
  