/// Représente une fiche de premiers secours (malaise, brûlure, etc.).
class FirstAidTip {
  final String id;
  final String titre;
  final String symptome;
  final String icone; // nom symbolique utilisé pour choisir l'icône à l'affichage
  final List<String> gestesAFaire;
  final List<String> gestesAEviter;
  final String numeroAAppeler;

  FirstAidTip({
    required this.id,
    required this.titre,
    required this.symptome,
    required this.icone,
    required this.gestesAFaire,
    required this.gestesAEviter,
    required this.numeroAAppeler,
  });
}
