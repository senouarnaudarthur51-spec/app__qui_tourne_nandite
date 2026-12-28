import 'package:app_hotel_nandite/utils/routeur.dart';
import 'package:flutter/material.dart';

class DrawerPerso extends StatelessWidget {
  const DrawerPerso({super.key});

  // Ouvre la page choisie
  void _aller(BuildContext context, String route) {
    Navigator.pushNamedAndRemoveUntil(context, route, (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const DrawerHeader(child: Text('Menu')),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Accueil'),
            onTap: () => _aller(context, Routeur.routeAccueil),
          ),
          ListTile(
            leading: const Icon(Icons.bed),
            title: const Text('Chambres'),
            onTap: () => _aller(context, Routeur.routeChambre),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_today),
            title: const Text('Réservations'),
            onTap: () => _aller(context, Routeur.routeReservation),
          ),
          ListTile(
            leading: const Icon(Icons.phone),
            title: const Text('Contact'),
            onTap: () => _aller(context, Routeur.routeContact),
          ),
        ],
      ),
    );
  }
}