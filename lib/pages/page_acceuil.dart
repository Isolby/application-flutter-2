
//importation des packages necessaires

import 'package:flutter/material.dart';

class PageAcceuil extends StatelessWidget {
  const PageAcceuil({super.key});

  @override
  Widget build(BuildContext context) {
    //retour de la page Scaffold qui contient la structure de base de la page profil
    return Scaffold(
      appBar: AppBar( //Mise en valeur de la barre de navigation en haut de la page
        backgroundColor: const Color.fromARGB(255, 210, 26, 13),
        foregroundColor: Colors.white,

        title: const Text("App INGC2"), //Titre de la barre de navigation
        centerTitle: true, //Centrer le titre
        //leading: Icon(Icons.settings),
       leading:IconButton( //Bouton profil en haut a gauche
          icon: const Icon(Icons.person), //Icone du bouton a mettre en place
          tooltip: 'Profil', //Texte afficher au survol du bouton
          onPressed: () {
            // Instructions pour le bouton profil
            print("Page de profil ici ");
            Navigator.pushNamed(context, "/Profil"); //Redirection vers la page de profil
          },
        ),
        actions: [ //Bouton recherche en haut a droite avec ses proprietes(nom,icone,etc.)
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Rechercher',
            onPressed: () {
              // Instruc page Acc
              print("Recherche");
            },
          ),
        ],
      ),
      body: const Center( //Centre le contenu de la page
        child: Column( //Colonne pour empiler les widgets verticalement
          mainAxisAlignment: MainAxisAlignment.center, //Pour centrer les widgets verticalement
          crossAxisAlignment: CrossAxisAlignment.center, //Pour centrer les widgets horizontalement
          mainAxisSize: MainAxisSize.max, //Pour prendre toute la place disponible

          children: [ //Liste des elements a afficher
            Text("Bienvenue dans l'application INGC2"),
            Text("Ceci est la page d'accueil"),
          ],
        ),
      ),
    );
  }
}
