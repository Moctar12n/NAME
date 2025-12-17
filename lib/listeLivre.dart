import 'package:flutter/material.dart';
import 'model/livre.dart';


class Listelivre extends StatefulWidget {
  const Listelivre({super.key});

  @override
  State<Listelivre> createState() => _ListelivreState();
}

class _ListelivreState extends State<Listelivre> {
  List<Livre> bibliotheque = [
    Livre("", "ESPRIT", "AVATAR", 2025, 1000,),
    Livre("", "EAU", "INA", 1923, 12),
    Livre("", "FEU", "HAMADY", 1999, 32),
    Livre("", "TERRE", "ZEN", 2004, 5),
    Livre("", "AIR", "BEN", 2003, 9),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Row(mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.book_online,
              color: Colors.white,
              size: 30,
              semanticLabel: 'Text to announce in accessibility modes',
            ),
            SizedBox(width: 10),
            Text(
              'boBooks',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.black,
      ),
      backgroundColor: Colors.white10,
      body: Center(
        child: ListView.builder(
          padding: const EdgeInsets.all(8),
          itemCount: bibliotheque.length,
          itemBuilder: (BuildContext context, int index) {
            return Card(
              elevation: 3,
              color: Colors.blueAccent,
              child: Container(


                color: Colors.black12,
                child: Row(
                  children: [
                    // Image
                    Container(
                      width: 60,
                      height: 100,
                      decoration: BoxDecoration(
                        borderRadius:BorderRadius.all(Radius.zero),
                        image: DecorationImage(
                          image: AssetImage(
                            'assets/${bibliotheque[index].image}',
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // Texts
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            bibliotheque[index].nom,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            ' ${bibliotheque[index].autheur}  ${bibliotheque[index].annee}',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}