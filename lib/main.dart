//importation des packages necessaires

import "package:app_ingc2/pages/page_acceuil.dart";
import "package:app_ingc2/pages/page_parametre.dart";
import "package:app_ingc2/pages/page_profil.dart";
import "package:flutter/material.dart";

void main() {
  runApp(const MonApplication()); //Lancement de l'application en appelant la classe MonApplication
}

//creation de la classe MonApplication qui etend StatelessWidget dont les widgets sont immuables
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
     //retour du MaterialApp qui contient la structure de base de l'application
    return MaterialApp(
      title: "Premiere Application ", //Titre globale a l'application
      home: PageAcceuil(), //Page d'accueil
    routes: { //Definition des routes pour la navigation entre les pages
      "/Acceuil": (context) => const PageAcceuil(),
      "/Profil":(context) => const PageProfil(),
      "Parametres":(context) => const PageParametre(),
    },
    //Gestion des routes inconnues, redirection vers la page d'accueil
    onUnknownRoute: (settings) => MaterialPageRoute(
      builder: (context) => const PageAcceuil(),
    ),
    );
  }
}
