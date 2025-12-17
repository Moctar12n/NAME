import 'package:flutter/material.dart';
import 'listeLivre.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<LoginPage> {
  final ControllerLogin = TextEditingController();
  final ControllerPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.border_color,
                  color: Colors.white,
                  size: 50,
                  semanticLabel: 'Text to announce in accessibility modes',
                ),
                SizedBox(width: 10),
                Text(
                  'BO Books',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ],
            ),

            Card(
              color: Colors.white70,
              elevation: 10,
              child: Padding(
                padding: const EdgeInsets.all(50),
                child: SizedBox(
                  height: 200,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextField(
                        controller: ControllerLogin,
                        decoration: InputDecoration(
                          label: Text("nom"),
                          hintText: "Entrez votre nom",
                        ),
                      ),
                      TextField(
                        controller: ControllerPassword,
                        obscureText: true,
                        decoration: InputDecoration(
                          label: Text("code"),

                          hintText: "votre mot de passe",
                        ),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          Colors.black,
                          foregroundColor: Colors.brown,
                        ),
                        onPressed: () {
                          if (ControllerLogin.text == "moctar" &&
                              ControllerPassword.text == '1234') {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => Listelivre(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'reprenez sil vous plais',
                                ),
                              ),
                            );
                          }
                        },
                        child: Text(
                          'Connexion',
                          style: TextStyle(
                            fontSize: 10,

                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              //screen
            ),
          ],
        ),
      ),
    );
  }
}