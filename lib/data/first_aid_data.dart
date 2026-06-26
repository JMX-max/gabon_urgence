import '../models/first_aid_tip.dart';

/// Fiches de premiers secours simulées localement.
/// Numéro affiché : 1300 (SAMU), 18 (Pompiers), 1710 (Gendarmerie/Police),
/// 112 (numéro d'urgence général depuis un portable au Gabon).
class FirstAidData {
  static List<FirstAidTip> all = [
    FirstAidTip(
      id: 'fa1',
      titre: 'Malaise / Perte de connaissance',
      symptome: 'La personne ne répond plus ou s\'effondre soudainement',
      icone: 'malaise',
      gestesAFaire: [
        'Vérifier si la personne respire et réagit',
        'La mettre en position latérale de sécurité si elle respire',
        'Desserrer les vêtements autour du cou',
        'Rester avec elle et surveiller sa respiration',
      ],
      gestesAEviter: [
        'Ne pas la laisser sur le dos si elle est inconsciente',
        'Ne rien lui faire boire ou manger',
        'Ne pas la déplacer sauf danger immédiat',
      ],
      numeroAAppeler: '1300',
    ),
    FirstAidTip(
      id: 'fa2',
      titre: 'Brûlure',
      symptome: 'Peau rouge, cloque ou brûlure au contact d\'une source de chaleur',
      icone: 'brulure',
      gestesAFaire: [
        'Refroidir la brûlure sous l\'eau tempérée pendant 15 à 20 minutes',
        'Retirer bijoux et vêtements proches de la zone (sauf collés à la peau)',
        'Couvrir avec un linge propre et humide',
      ],
      gestesAEviter: [
        'Ne jamais appliquer de pommade, beurre ou dentifrice',
        'Ne pas percer les cloques',
        'Ne pas utiliser de glace directement sur la peau',
      ],
      numeroAAppeler: '1300',
    ),
    FirstAidTip(
      id: 'fa3',
      titre: 'Hémorragie / Saignement important',
      symptome: 'Plaie qui saigne abondamment et ne s\'arrête pas',
      icone: 'hemorragie',
      gestesAFaire: [
        'Comprimer fermement la plaie avec un linge propre',
        'Allonger la personne si possible',
        'Maintenir la pression jusqu\'à l\'arrivée des secours',
      ],
      gestesAEviter: [
        'Ne pas retirer un objet planté dans la plaie',
        'Ne pas relâcher la pression pour vérifier',
      ],
      numeroAAppeler: '1300',
    ),
    FirstAidTip(
      id: 'fa4',
      titre: 'Accident de la route',
      symptome: 'Choc, collision ou personne blessée sur la chaussée',
      icone: 'accident',
      gestesAFaire: [
        'Sécuriser la zone (triangle, feux de détresse)',
        'Ne pas déplacer un blessé sauf danger immédiat (feu, circulation)',
        'Appeler les secours en donnant la localisation précise',
        'Rassurer la victime et rester à ses côtés',
      ],
      gestesAEviter: [
        'Ne pas retirer le casque d\'un motard sauf urgence vitale',
        'Ne pas donner à boire à la victime',
      ],
      numeroAAppeler: '18',
    ),
    FirstAidTip(
      id: 'fa5',
      titre: 'Étouffement',
      symptome: 'La personne ne peut plus parler, tousser ni respirer',
      icone: 'etouffement',
      gestesAFaire: [
        'Donner 5 claques fermes entre les omoplates',
        'Si cela ne fonctionne pas, pratiquer la méthode de Heimlich (compressions abdominales)',
        'Appeler les secours si l\'obstruction persiste',
      ],
      gestesAEviter: [
        'Ne pas mettre les doigts dans la bouche pour chercher l\'objet à l\'aveugle',
        'Ne pas laisser la personne seule',
      ],
      numeroAAppeler: '1300',
    ),
    FirstAidTip(
      id: 'fa6',
      titre: 'Agression / Insécurité',
      symptome: 'Vol, agression physique ou situation de danger immédiat',
      icone: 'securite',
      gestesAFaire: [
        'Se mettre en sécurité dans un lieu fermé si possible',
        'Appeler la police en donnant votre position exacte',
        'Noter les détails utiles (description, plaque, direction)',
      ],
      gestesAEviter: [
        'Ne pas poursuivre l\'agresseur',
        'Ne pas intervenir physiquement si le danger persiste',
      ],
      numeroAAppeler: '1710',
    ),
  ];
}
