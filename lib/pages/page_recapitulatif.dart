import 'package:app_hotel_nandite/models/reservation.dart';
import 'package:flutter/material.dart';

class PageRecapitulatif extends StatelessWidget {
  const PageRecapitulatif({super.key});

  @override
  Widget build(BuildContext context) {
    // La réservation envoyée par la page réservation
    final r = ModalRoute.of(context)!.settings.arguments as Reservation;

    return Scaffold(
      appBar: AppBar(title: const Text('Récapitulatif'), centerTitle: true),
      body: Container(
        // Même image de fond que la page contact
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/Terrasse tropicale de l’Hôtel Nandité.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.white.withOpacity(0.5),
              BlendMode.srcATop,
            ),
          ),
        ),
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Même carte que la page contact
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: const Text('Client'),
                    subtitle: Text('${r.prenom} ${r.nom}'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.bed),
                    title: const Text('Chambre'),
                    subtitle: Text('${r.chambre.nom}, ${r.nuits} nuit(s)'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.payments),
                    title: const Text('Total'),
                    subtitle: Text('${r.total} FCFA'),
                  ),
                ],
              ),
            ),
                      const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Merci ${r.prenom}, votre réservation est confirmée.'),
                  ),
                );
              },
              child: const Text('Confirmer'),
            ),],
        ),
        
      ),
    );
  }
}