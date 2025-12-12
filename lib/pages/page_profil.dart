//importation du package material de flutter pour utiliser les widgets materiels

import 'package:flutter/material.dart';

//creation de la page Profil qui etend StatelessWidget dont les widgets sont immuables
class PageProfil extends StatelessWidget {
  const PageProfil({super.key});
  //lorsque dans le widjet si tout est constant on peut mettre const avant le widget
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //drawer permet definir un menu deroulant
      endDrawer: Drawer(
        //endrower le place a droite; drawer a gauche
        // listview (optimise plus) et column permettent des Elements scrolables dans le menu deroulant
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            SizedBox(
              height: 80, //hauteur de l'entete
              child: DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.blue,
                ), //specifier une couleure
                child: Row(
                  //mainAxisAlignment: MainAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset(
                      'assets/images/ESMT.png',
                    ), //asset: recuperer une image en local; .network:depuis internet avec url
                    Text(
                      "Menu",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20, //20px
                        fontWeight: FontWeight.bold,
                      ), //avoir un text et une icone. Proprete style pour modifier le style du texte
                    ),
                  ],
                ),
              ),
            ), //taille de l'entete DrawerHeader est l'entete

            //menu deroulant a droite du drower
            ListTile(
              tileColor: const Color.fromARGB(
                255,
                195,
                192,
                230,
              ), //couleur sur le fond
              title: Text(
                "Aceuil",
                style: TextStyle(color: const Color.fromARGB(255, 1, 6, 15)),
              ), //backgroundColor est dynamique donc pas de const
              trailing: const Icon(Icons.chevron_right), //icone a droite
              onTap: () {
                //un clic sur l'element du menu deroulant amene; ontap est une fonction
                Navigator.pushNamed(
                  context,
                  '/acceuil',
                ); // vers la page d'acceuil
              },
            ),

            //Widget diverder pour separer les listile; sizedbox peut aussi separer
            //Divider(
            //color: Colors.black,
            //thickness: 1, //epaisseur de la ligne
            //), //est utiliser pour separer les elements avec une ligne
            SizedBox(height: 5), //espace de 5px entre les elements
            ListTile(
              tileColor: const Color.fromARGB(
                255,
                195,
                192,
                230,
              ), //couleur sur le fond
              title: Text(
                "Parametres",
                style: TextStyle(color: Colors.blue),
              ), //backgroundColor est dynamique donc pas de const
              trailing: const Icon(Icons.chevron_right), //icone a droite
              onTap: () {
                //un clic sur l'element du menu deroulant amene
                Navigator.pushNamed(
                  context,
                  '/parametres',
                ); // vers la page des parametres
              },
            ),
          ],
        ),
      ),

      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: const Color.fromARGB(255, 70, 14, 14),
        title: const Text("Profil"),
        centerTitle: true,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [Text("Page Profil")],
        ),
      ),
    );
  }
}