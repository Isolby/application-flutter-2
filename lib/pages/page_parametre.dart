//Importation du package material de flutter pour utiliser les widgets materiels

import 'package:flutter/material.dart';


class PageParametre extends StatelessWidget {
  const PageParametre({super.key});

  @override
  Widget build(BuildContext context) {
    //retour de la page Scaffold qui contient la structure de base de la page profil
    return Scaffold(
      appBar: AppBar( //Mise en valeur de la barre de navigation en haut de la page
        title: const Text("Page Parametres"),
      ),
      body: const Center( //Centre le contenu de la page, const pour dire que les elements du menu ne vont pas changer
        child: Column( //Colonne pour empiler les widgets verticalement
          mainAxisAlignment: MainAxisAlignment.center, //Centrer les widgets verticalement
          children: [
            Text("Bienvenue dans les parametres")
          ],
        ),
      ),
      
    );
}}