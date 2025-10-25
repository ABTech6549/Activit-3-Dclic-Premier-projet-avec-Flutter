// main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    var materialApp = MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Magazine infos',

      home: const pageAccueil(title: 'Magazine Infos'),
    );
    return materialApp;
  }
}

class pageAccueil extends StatefulWidget {
  const pageAccueil({super.key, required this.title});

  final String title;

  @override
  State<pageAccueil> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<pageAccueil> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        centerTitle: true,

        leading: IconButton(
          icon: const Icon(Icons.menu), // icône du menu
          color: Colors.white, // couleur blanche de l’icône
          onPressed: () {
            // Action quand on clique sur le menu
            debugPrint('Menu à gauche cliqué !');
          },
        ),
        title: const Text(
          'Magazine Infos',
          style: TextStyle(
            color: Colors.white, // texte du titre en blanc
            fontWeight: FontWeight.bold, // optionnel : texte en gras
          ),
        ),
        // 🔍 Icône recherche à droite
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            color: Colors.white,
            onPressed: () {
              debugPrint('Recherche cliquée !');
            },
          ),
        ],
      ),
      body: Center(
        child: Image.asset(
          'assets/images/imag.jpeg',
          width: double.infinity, // prend toute la largeur de l'écran
          fit: BoxFit.cover, // ajuste l'image pour remplir l'espace
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Action au clic
          debugPrint('Tu as cliqué dessus');
          //  afficher un message à l'écran, :
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Tu as cliqué dessus')));
        },
        backgroundColor: Colors.green, // couleur d'arrière-plan du bouton
        child: const Text(
          'Click',
          style: TextStyle(
            color: Colors.white, // couleur du texte du bouton
            fontWeight: FontWeight.bold,
          ),
        ),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
