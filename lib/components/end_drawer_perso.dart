import 'package:flutter/material.dart';

class EndDrawerPerso extends StatelessWidget {
  const EndDrawerPerso({super.key});
  @override
  Widget build(BuildContext context) {
    
    return Drawer(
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
      );
  }
}
