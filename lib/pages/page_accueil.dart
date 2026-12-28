import 'package:app_hotel_nandite/utils/routeur.dart';
import 'package:flutter/material.dart';
import 'package:app_hotel_nandite/components/drawer_perso.dart';

class PageAccueil extends StatefulWidget {
  const PageAccueil({super.key});

  @override
  State<PageAccueil> createState() => _PageAccueilState();
}

class _PageAccueilState extends State<PageAccueil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //pas d appbar pour la page d accueil
      drawer: const DrawerPerso(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            //Image avec menu
            Container(
              width: double.infinity,
              height: 3000,

              child: Stack(
                children: [
                  //Image en arrière plan
                Image.asset(
                    'assets/images/fond_accueil.png',
                     width: double.infinity,
                     fit: BoxFit.fitWidth, // toute la largeur, sans couper
                  ),

                  //Menu sur l image
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,

                    child: SafeArea(
                      bottom: false,
                      child: Container(
                        color: Colors.black.withOpacity(0.5),

                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                          children: [
                            Builder(
                             builder: (context) => IconButton(
                             icon: const Icon(Icons.menu, color: Colors.white),
                             onPressed: () => Scaffold.of(context).openDrawer(),
                             ),
),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, '/page-chambre');
                              },
                              child: const Text(
                                'Chambres',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, Routeur.routeReservation);
                              },
                              child: const Text(
                                'Réservations',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.pushNamed(context, Routeur.routeContact);
                              },
                              child: const Text(
                                'Contact',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // PARTIE INFERIEURE SANS IMAGE
            Container(
              width: double.infinity,
              height: 200,
              color: Colors.white,

              child: const Center(child: Text('Dal akk jamm Hotel Nandite', style: TextStyle(color: Colors.black, fontSize: 24, fontWeight: FontWeight.bold),)),
            ),
          ],
        ),
      ),
    );
  }
}
