//importation du package material de flutter pour utiliser les widgets materiels

import 'package:flutter/material.dart';


//creation de la page Profil qui etend StatelessWidget dont les widgets sont immuables
class PageProfil extends StatelessWidget {
  const PageProfil({super.key}); 

  @override
  Widget build(BuildContext context) {
    //retour de la page Scaffold qui contient la structure de base de la page profil
    return Scaffold(endDrawer: Drawer( //Ajout d'un drawer (Menu lateral droite)
        child: ListView(//Creation d'une liste dans notre menu lateral droite
          children: [
            const DrawerHeader( //Creation d'une entete. const pour dire que les elements du menu ne vont pas changer
              decoration: BoxDecoration( //Decoration du header(couleur, font, etc)
                color: Colors.blue,
              ),
              child: Text(
                "Menu",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            //1er element du menu (profil) avec ses proprietes
            ListTile(title: Text("Profil", style: TextStyle(color: Colors.blueAccent)), 
            trailing:Icon(Icons.chevron_right),
            onTap: (){
              Navigator.pushNamed(context, "/Acceuil"); //Redirection vers la page d'accueil a travers un chevron vers la droite
            },),  
            //2eme element du menu (parametres) avec ses proprietes  
            ListTile(title: Text("Parametres", style: TextStyle(color: Colors.blueAccent)), 
            trailing:Icon(Icons.chevron_right),
            onTap: (){
              Navigator.pushNamed(context, "/Acceuil");} //Redirection vers la page d'accueil a travers un chevron vers la droite
        )],
        ),
      ),
      appBar: AppBar(
        title: const Text("Page Profil"),
      ),
      body: const Center( //Centre le contenu de la page
        child: Column( //Colonne pour empiler les widgets verticalement
          mainAxisAlignment: MainAxisAlignment.center, //Centrer les widgets verticalement
          children: [
            Text("Bienvenue sur votre profil"), //Texte a afficher
          ],
        ),
      ),
      
    );
}}