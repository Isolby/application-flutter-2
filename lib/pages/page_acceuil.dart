//importation des packages necessaires

import 'dart:math';

import 'package:flutter/material.dart';

class PageAcceuil extends StatelessWidget {
  const PageAcceuil({super.key});

  @override
  Widget build(BuildContext context) {
    //retour de la page Scaffold qui contient la structure de base de la page profil
    return Scaffold(
      endDrawer: Drawer(
        child: ListView(
          children: [
            SizedBox(
              height: 80,
              child: DrawerHeader(
                decoration: BoxDecoration(color: Colors.blueAccent),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset("assets/images/ESMT.png"),
                    Text("Menu"),
                  ],
                ),
              ),
            ),
            ListTile(
              tileColor: Colors.amber,
              trailing: const Icon(Icons.chevron_right),
              title: Text("Profil"),
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/profil",
                  (predicate) => false,
                );
              }, 
            ),
            SizedBox(height: 20,),
             ListTile(
              tileColor: Colors.amber,
              trailing: const Icon(Icons.chevron_right),
              title: Text("Parametres"),
              onTap: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  "/parametres",
                  (predicate) => false,
                );
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(
        //Mise en valeur de la barre de navigation en haut de la page
        backgroundColor: const Color.fromARGB(255, 210, 26, 13),
        foregroundColor: Colors.white,

        title: const Text("App INGC2"), //Titre de la barre de navigation
        centerTitle: true, //Centrer le titre
        //leading: Icon(Icons.settings),
        leading: IconButton(
          //Bouton profil en haut a gauche
          icon: const Icon(Icons.person), //Icone du bouton a mettre en place
          tooltip: 'Profil', //Texte afficher au survol du bouton
          onPressed: () {
            // Instructions pour le bouton profil
            print("Page de profil ici ");
            Navigator.pushNamed(
              context,
              "/Profil",
            ); //Redirection vers la page de profil
          },
        ),
        // actions: [
        //   //Bouton recherche en haut a droite avec ses proprietes(nom,icone,etc.)
        //   IconButton(
        //     icon: const Icon(Icons.search),
        //     tooltip: 'Rechercher',
        //     onPressed: () {
        //       // Instruc page Acc
        //       print("Recherche");
        //     },
        //   ),

        //   IconButton(
        //     icon: const Icon(Icons.settings),
        //     tooltip: 'Pamatres',
        //     onPressed: () {
        //       // Instruc page Parametres
        //       print("Parametres");
        //     },
        //   ),
        // ],
      ),
      body: Center(
        //Centre le contenu de la page
        child: Container(
          margin: EdgeInsets.all(20), //Marge externe autour du conteneur
          width:
              double.infinity, //Prend toute la largeur disponible du conteneur
          decoration: BoxDecoration(
            border: Border.all(color: Colors.green, width: 4),
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ), //Bordure arrondie

          child: SingleChildScrollView( //Pour que la page soit scrollable si le contenu depasse la taille de l'ecran
            child: Column(
              //Colonne pour empiler les widgets verticalement
              spacing: 20, //Espace de 20 pixels entre les widgets
              mainAxisAlignment: MainAxisAlignment
                  .center, //Pour centrer les widgets verticalement
              crossAxisAlignment: CrossAxisAlignment
                  .center, //Pour centrer les widgets horizontalement
              mainAxisSize:
                  MainAxisSize.max, //Pour prendre toute la place disponible

              children: [
                //Liste des elements a afficher
                Container(
                  margin: EdgeInsets.all(20),
                  child: Card(
                    elevation: 10,
                    child: Image.asset('assets/images/ESMT.png'),
                  ),
                ),
                Container(width: 200, height: 200, color: Colors.red),
                Container(
                  margin: EdgeInsets.all(20), //Marge interne autour de l'image
                  child: ClipRRect(
                    //Pour arrondir les coins de l'image
                    borderRadius: BorderRadius.circular(50),
                    child: Image.asset('assets/images/ESMT.png'),
                  ),
                ),
                Container(width: 200, height: 200, color: Colors.purple),
                Text("Bienvenue dans l'application INGC2"),
                Text("Ceci est la page d'accueil"),
                Container(
                  clipBehavior: Clip
                      .hardEdge, // Force l'enfant a respecter les limites du container
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 3),
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                  ),
                  child: Image.asset('assets/images/ESMT.png'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
