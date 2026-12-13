import 'dart:math';

import 'diffusion.dart';

class Emission {
  final String id;
  final String nom;
  final String chaineRadio;
  final String imagePath;
  final List<Diffusion> diffusions;

  Emission({
    required this.id,
    required this.nom,
    required this.chaineRadio,
    required this.imagePath,
    required this.diffusions,
  });

  static List<Diffusion> genererDiffusionsAleatoires() {
    final random = Random();
    List<Diffusion> liste = [];
    int nombreDiffusions = random.nextInt(5) + 1;

    for (int i = 0; i < nombreDiffusions; i++) {
      int jour = random.nextInt(28) + 1;
      int mois = random.nextInt(12) + 1;
      int annee = 2026;
      String dateFormatee =
          "$annee-${mois.toString().padLeft(2, '0')}-${jour.toString().padLeft(2, '0')}";

      liste.add(Diffusion(nom: "Diffusion ${i + 1}", date: dateFormatee));
    }
    return liste;
  }
}
