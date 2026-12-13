import 'package:flutter/foundation.dart';

import '../models/emission.dart';

class EmissionController extends ChangeNotifier {
  List<Emission> _emissions = [];

  List<Emission> get emissions => _emissions;

  void loadEmissions() {
    _emissions = [
      Emission(
        id: '1',
        nom: 'Documentaires',
        chaineRadio: 'Radio 4',
        imagePath: 'https://picsum.photos/seed/doc/400/300',
        diffusions: Emission.genererDiffusionsAleatoires(),
      ),
      Emission(
        id: '2',
        nom: 'Tendances Mode',
        chaineRadio: 'Radio 3',
        imagePath: 'https://picsum.photos/seed/mode/400/300',
        diffusions: Emission.genererDiffusionsAleatoires(),
      ),
      Emission(
        id: '3',
        nom: 'Enquêtes Criminelles',
        chaineRadio: 'Radio 2',
        imagePath: 'https://picsum.photos/seed/crime/400/300',
        diffusions: Emission.genererDiffusionsAleatoires(),
      ),
      Emission(
        id: '4',
        nom: 'Match de Foot',
        chaineRadio: 'Radio 5',
        imagePath: 'https://picsum.photos/seed/foot/400/300',
        diffusions: Emission.genererDiffusionsAleatoires(),
      ),
      Emission(
        id: '5',
        nom: 'Streaming Metro',
        chaineRadio: 'Radio 1',
        imagePath: 'https://picsum.photos/seed/metro/400/300',
        diffusions: Emission.genererDiffusionsAleatoires(),
      ),
      Emission(
        id: '6',
        nom: 'Que des news',
        chaineRadio: 'Radio 4',
        imagePath: 'https://picsum.photos/seed/news/400/300',
        diffusions: Emission.genererDiffusionsAleatoires(),
      ),
    ];
    notifyListeners();
  }

  Emission onEmissionSelected(String id) {
    return _emissions.firstWhere((emission) => emission.id == id);
  }
}
