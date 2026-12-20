class IntegekanyaZone {
  final String zone;
  final String riskFr;
  final String riskRn;
  final String levelFr;
  final String levelRn;
  final String adviceFr;
  final String adviceRn;

  const IntegekanyaZone({
    required this.zone,
    required this.riskFr,
    required this.riskRn,
    required this.levelFr,
    required this.levelRn,
    required this.adviceFr,
    required this.adviceRn,
  });
}

class IntegekanyaHazard {
  final String id;
  final String icon;
  final String labelFr;
  final String labelRn;
  final String warningFr;
  final String warningRn;

  const IntegekanyaHazard({
    required this.id,
    required this.icon,
    required this.labelFr,
    required this.labelRn,
    required this.warningFr,
    required this.warningRn,
  });
}

class IntegekanyaGuide {
  final String phaseFr;
  final String phaseRn;
  final List<String> tipsFr;
  final List<String> tipsRn;

  const IntegekanyaGuide({
    required this.phaseFr,
    required this.phaseRn,
    required this.tipsFr,
    required this.tipsRn,
  });
}

class IntegekanyaPrepItem {
  final String id;
  final String labelFr;
  final String labelRn;
  bool checked;

  IntegekanyaPrepItem({
    required this.id,
    required this.labelFr,
    required this.labelRn,
    this.checked = false,
  });
}

const List<IntegekanyaZone> integekanyaZones = [
  IntegekanyaZone(
    zone: 'Gatumba / Kajaga (Démo)',
    riskFr: 'Inondations & montée des eaux',
    riskRn: 'Imyuzure n’ukwiyongera kw’amazi',
    levelFr: 'Surveillance renforcée',
    levelRn: 'Kugenzura bikomeye',
    adviceFr: 'Éviter les zones basses lors de fortes pluies et préparer les documents essentiels.',
    adviceRn: 'Irinde ahantu hasi mu gihe c’imvura nyinshi kandi utegure impapuro z’ingenzi.',
  ),
  IntegekanyaZone(
    zone: 'Hauteurs de Bujumbura (Démo)',
    riskFr: 'Glissements de terrain & chutes de pierres',
    riskRn: 'Inkukura n’amabuye akoroka',
    levelFr: 'Vigilance modérée',
    levelRn: 'Kwitegura',
    adviceFr: 'Surveiller toute fissure inhabituelle sur les versants après plusieurs heures de pluie.',
    adviceRn: 'Raba imigaga idasanzwe ku misozi inyuma y’imvura nyinshi.',
  ),
  IntegekanyaZone(
    zone: 'Plateaux & versants agricoles (Démo)',
    riskFr: 'Érosion & ravinement',
    riskRn: 'Inkukura n’ukugenda kw’ivu',
    levelFr: 'Vigilance préventive',
    levelRn: 'Kwikingira',
    adviceFr: 'Maintenir les haies anti-érosives et dégager les canaux de drainage en sécurité.',
    adviceRn: 'Kingira imigende irwanya inkukura kandi ukure ibizivye amazi uri ahantu h’umutekano.',
  ),
];

const List<IntegekanyaHazard> integekanyaHazards = [
  IntegekanyaHazard(
    id: 'flood',
    icon: '🌊',
    labelFr: 'Montée d’eau / Route inondée',
    labelRn: 'Amazi yarenze inkombe / Ibarabara ryuzuye amazi',
    warningFr: 'Ne jamais traverser une eau en mouvement. Prendre une photo uniquement depuis un lieu sûr.',
    warningRn: 'Ntujabuke amazi atemba. Fata ifoto uri ahantu h’umutekano gusa.',
  ),
  IntegekanyaHazard(
    id: 'landslide',
    icon: '⛰️',
    labelFr: 'Fissures / Glissement de terrain',
    labelRn: 'Imigaga / Isi iriko irasenyuka',
    warningFr: 'S’éloigner immédiatement de la pente et alerter les autorités locales sans attendre.',
    warningRn: 'Hunga ako kanya umusozi utekane kandi umenyeshe abategetsi.',
  ),
  IntegekanyaHazard(
    id: 'erosion',
    icon: '🌧️',
    labelFr: 'Ravinement / Forte érosion',
    labelRn: 'Inkukura zikomeye',
    warningFr: 'Signaler la zone pour évaluation technique et protection des habitations en aval.',
    warningRn: 'Menyesha ahari inkukura kugira abahinga bahasuzume.',
  ),
];

const List<IntegekanyaGuide> integekanyaGuides = [
  IntegekanyaGuide(
    phaseFr: 'Avant la catastrophe',
    phaseRn: 'Imbere y’ikiza',
    tipsFr: [
      'Conserver les documents importants dans une pochette imperméable.',
      'Identifier un point de rencontre familial et une voie d’évacuation sûre.',
      'Préparer de l’eau potable, une lampe et une trousse de premiers secours.',
    ],
    tipsRn: [
      'Bika impapuro z’ingenzi ahantu amazi adashikira.',
      'Menya aho umuryango uhurira n’inzira yo guhungirako.',
      'Tegura amazi meza, itoroshi n’imiti ya mbere.',
    ],
  ),
  IntegekanyaGuide(
    phaseFr: 'Pendant une inondation',
    phaseRn: 'Mu gihe c’imyuzure',
    tipsFr: [
      'Éviter les eaux en mouvement et ne pas traverser de rivière en crue.',
      'S’éloigner des installations électriques touchées par l’eau.',
      'Rejoindre un lieu sûr selon les consignes officielles.',
    ],
    tipsRn: [
      'Irinde amazi atemba kandi ntujabuke uruzi rwuzuye.',
      'Ja kure y’insinga z’umuyagankuba ziri mu mazi.',
      'Ja ahantu h’umutekano ukurikije impanuro z’abategetsi.',
    ],
  ),
  IntegekanyaGuide(
    phaseFr: 'Après la catastrophe',
    phaseRn: 'Inyuma y’ikiza',
    tipsFr: [
      'Ne pas entrer dans un bâtiment endommagé avant vérification.',
      'Éviter l’eau potentiellement contaminée et les câbles électriques au sol.',
      'Attendre l’autorisation des autorités avant de retourner dans une zone évacuée.',
    ],
    tipsRn: [
      'Ntiwinjire mu nzu zasenyutse zitasuzumwe.',
      'Irinde amazi yanduye n’insinga z’umuyagankuba ziri hasi.',
      'Rindira uruhusha rw’abategetsi imbere yo gusubira mu rugo.',
    ],
  ),
];

final List<IntegekanyaPrepItem> initialIntegekanyaPrep = [
  IntegekanyaPrepItem(
    id: 'P1',
    labelFr: 'Documents importants protégés (pochette étanche)',
    labelRn: 'Impapuro z’ingenzi zibitswe neza',
  ),
  IntegekanyaPrepItem(
    id: 'P2',
    labelFr: 'Eau potable & médicaments essentiels prêts',
    labelRn: 'Amazi meza n’imiti ya ngombwa biteguwe',
  ),
  IntegekanyaPrepItem(
    id: 'P3',
    labelFr: 'Lampe torche & batterie de secours',
    labelRn: 'Itoroshi n’ibateri yo kwifashisha',
  ),
  IntegekanyaPrepItem(
    id: 'P4',
    labelFr: 'Point de rencontre familial & contacts connus',
    labelRn: 'Aho umuryango uhurira n’inomero zo gutabara bizwi',
  ),
];
