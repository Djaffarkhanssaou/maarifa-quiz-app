import '../models/models.dart';

class QuizData {
  static const List<Question> questions = [
    Question(id:'h001',text:"En quelle année les Comores ont-elles obtenu leur indépendance ?",options:["1974","1975","1976","1978"],correctIndex:1,explanation:"Les Comores ont déclaré leur indépendance le 6 juillet 1975 après un référendum en décembre 1974.",category:'histoire',difficulty:'debutant'),
    Question(id:'h002',text:"Qui a proclamé l'indépendance des Comores en 1975 ?",options:["Ali Soilihi","Ahmed Abdallah","Saïd Mohamed Djohar","Azali Assoumani"],correctIndex:1,explanation:"Ahmed Abdallah a proclamé l'indépendance le 6 juillet 1975. Il est le premier président de l'Union des Comores.",category:'histoire',difficulty:'debutant'),
    Question(id:'h003',text:"Quelle île des Comores est restée française après l'indépendance de 1975 ?",options:["Anjouan","Mohéli","Grande Comore","Mayotte"],correctIndex:3,explanation:"Mayotte a voté pour rester française lors du référendum de 1974. Elle est devenue département français en 2011.",category:'histoire',difficulty:'debutant',isPiege:true),
    Question(id:'h004',text:"En quelle année les Comores sont-elles devenues officiellement un protectorat français ?",options:["1841","1886","1912","1947"],correctIndex:0,explanation:"En 1841, les Comores deviennent un protectorat français. La France imposa son autorité sur l'archipel.",category:'histoire',difficulty:'confirme'),
    Question(id:'h005',text:"Quel événement majeur s'est produit aux Comores en 1997 ?",options:["Un coup d'état","La sécession d'Anjouan","Un tremblement de terre","L'élection d'Azali"],correctIndex:1,explanation:"En 1997, Anjouan et Mohéli déclarent leur sécession, souhaitant revenir sous autorité française.",category:'histoire',difficulty:'confirme'),
    Question(id:'h006',text:"La Constitution de 2001 a établi quel type de régime aux Comores ?",options:["Monarchie","République fédérale","L'Union des Comores","République islamique"],correctIndex:2,explanation:"La Constitution de 2001 créa l'Union des Comores, donnant plus d'autonomie aux îles.",category:'histoire',difficulty:'confirme'),
    Question(id:'h007',text:"Quel sultan a abdiqué face à la colonisation française en 1909 ?",options:["Said Ali","Saïd Omar","Ahmed Abdallah","Ali Soilihi"],correctIndex:0,explanation:"Said Ali, sultan de la Grande Comore, abdiqua en 1909 sous la pression coloniale française.",category:'histoire',difficulty:'expert'),
    Question(id:'h008',text:"Quel coup d'état a renversé Ahmed Abdallah en 1975 ?",options:["Celui d'Ali Soilihi","Celui d'Azali","Celui de Djohar","Celui de Bacar"],correctIndex:0,explanation:"Ali Soilihi a renversé Ahmed Abdallah peu après l'indépendance et a instauré un régime révolutionnaire.",category:'histoire',difficulty:'expert'),
    Question(id:'g001',text:"Quel volcan actif est situé sur la Grande Comore ?",options:["Mont Choungui","Mont Ntringui","Mont Karthala","Mont Moya"],correctIndex:2,explanation:"Le mont Karthala est un volcan actif sur la Grande Comore. Son cratère est l'un des plus grands du monde.",category:'géographie',difficulty:'debutant'),
    Question(id:'g002',text:"Quel canal sépare les Comores du Mozambique ?",options:["Canal du Mozambique","Canal de Suez","Canal du Cap","Détroit de Malacca"],correctIndex:0,explanation:"Le canal du Mozambique sépare l'archipel des Comores du continent africain sur environ 1 670 km.",category:'géographie',difficulty:'debutant'),
    Question(id:'g003',text:"Quelle est la capitale des Comores ?",options:["Mutsamudu","Fomboni","Moroni","Domoni"],correctIndex:2,explanation:"Moroni est la capitale des Comores, située sur l'île de Grande Comore (Ngazidja).",category:'géographie',difficulty:'debutant'),
    Question(id:'g004',text:"Combien d'îles composent l'Union des Comores ?",options:["2","3","4","5"],correctIndex:1,explanation:"L'Union des Comores est composée de 3 îles : Grande Comore (Ngazidja), Anjouan (Ndzuani) et Mohéli (Mwali).",category:'géographie',difficulty:'debutant'),
    Question(id:'g005',text:"Quelle est la superficie totale de l'Union des Comores ?",options:["1 861 km²","2 235 km²","3 100 km²","925 km²"],correctIndex:0,explanation:"L'Union des Comores couvre 1 861 km², répartis entre les trois îles principales.",category:'géographie',difficulty:'confirme'),
    Question(id:'g006',text:"Quelle est la capitale d'Anjouan ?",options:["Moroni","Mutsamudu","Fomboni","Domoni"],correctIndex:1,explanation:"Mutsamudu est la capitale d'Anjouan (Ndzuani), deuxième plus grande ville des Comores.",category:'géographie',difficulty:'confirme'),
    Question(id:'g007',text:"Quelle île des Comores est la plus petite ?",options:["Grande Comore","Anjouan","Mohéli","Mayotte"],correctIndex:2,explanation:"Mohéli (Mwali) est la plus petite des trois îles avec environ 290 km².",category:'géographie',difficulty:'confirme'),
    Question(id:'g008',text:"Le mont Karthala culmine à quelle altitude ?",options:["1 500 m","1 784 m","2 361 m","2 900 m"],correctIndex:2,explanation:"Le mont Karthala culmine à 2 361 mètres, point culminant des Comores.",category:'géographie',difficulty:'expert'),
    Question(id:'g009',text:"Quelle est la capitale de Mohéli ?",options:["Moroni","Mutsamudu","Fomboni","Domoni"],correctIndex:2,explanation:"Fomboni est la capitale de Mohéli (Mwali), la plus petite île des Comores.",category:'géographie',difficulty:'confirme'),
    Question(id:'c001',text:"Quelles sont les langues officielles des Comores ?",options:["Français uniquement","Arabe uniquement","Comorien uniquement","Comorien, Arabe et Français"],correctIndex:3,explanation:"Les Comores ont trois langues officielles : le comorien (shikomori), l'arabe et le français.",category:'culture',difficulty:'debutant'),
    Question(id:'c002',text:"Quelle est la religion principale aux Comores ?",options:["Christianisme","Islam","Animisme","Hindouisme"],correctIndex:1,explanation:"L'Islam est pratiqué par environ 98% de la population comorienne. Il est arrivé vers le Xe siècle.",category:'culture',difficulty:'debutant'),
    Question(id:'c003',text:"Comment appelle-t-on la grande fête traditionnelle comorienne ?",options:["Anda","Maulidi","Arusi","Djumbe"],correctIndex:0,explanation:"L'Anda (Grand Mariage) est la cérémonie traditionnelle la plus importante aux Comores.",category:'culture',difficulty:'confirme'),
    Question(id:'c004',text:"Quel est le vêtement traditionnel des femmes comoriennes ?",options:["Boubou","Shintriho","Leso","Chiromani"],correctIndex:3,explanation:"Le chiromani est le vêtement traditionnel des femmes comoriennes, un tissu coloré noué autour du corps.",category:'culture',difficulty:'confirme'),
    Question(id:'c005',text:"Quelle épice fait la célébrité des Comores ?",options:["Poivre","Cannelle","Ylang-ylang","Vanille"],correctIndex:2,explanation:"L'ylang-ylang est l'épice la plus célèbre des Comores, l'un des plus grands producteurs mondiaux.",category:'culture',difficulty:'debutant'),
    Question(id:'c006',text:"Que représentent les 4 étoiles du drapeau comorien ?",options:["Les 4 présidents","Les 4 îles","Les 4 religions","Les 4 langues"],correctIndex:1,explanation:"Les 4 étoiles représentent les 4 îles : Grande Comore, Anjouan, Mohéli et Mayotte.",category:'culture',difficulty:'debutant'),
    Question(id:'c007',text:"Quel instrument de musique traditionnel est populaire aux Comores ?",options:["Kora","Twarab","Djembé","Balafon"],correctIndex:1,explanation:"Le Twarab (ou Taarab) est un genre musical très populaire aux Comores, mêlant influences arabes et africaines.",category:'culture',difficulty:'expert'),
    Question(id:'i001',text:"Quel est le régime politique de l'Union des Comores ?",options:["Monarchie","République fédérale islamique","République parlementaire","Dictature"],correctIndex:1,explanation:"L'Union des Comores est une République fédérale islamique. L'Islam est la religion d'État.",category:'institutions',difficulty:'confirme'),
    Question(id:'i002',text:"Combien de temps dure le mandat présidentiel aux Comores ?",options:["4 ans","5 ans","6 ans","7 ans"],correctIndex:1,explanation:"Le président de l'Union des Comores est élu pour un mandat de 5 ans, renouvelable une fois.",category:'institutions',difficulty:'confirme'),
    Question(id:'i003',text:"Qui est l'actuel président de l'Union des Comores ?",options:["Ahmed Abdallah","Azali Assoumani","Saïd Mohamed Djohar","Ibrahim Halidi"],correctIndex:1,explanation:"Azali Assoumani est le président de l'Union des Comores, réélu en 2024.",category:'institutions',difficulty:'debutant'),
    Question(id:'i004',text:"Comment s'appelle le parlement des Comores ?",options:["Sénat","Assemblée nationale","Assemblée de l'Union","Conseil d'État"],correctIndex:2,explanation:"L'Assemblée de l'Union est le parlement des Comores, composé de 33 députés.",category:'institutions',difficulty:'expert'),
    Question(id:'e001',text:"Quelle est la monnaie officielle des Comores ?",options:["Euro","Franc comorien","Shilling","Franc CFA"],correctIndex:1,explanation:"Le franc comorien (KMF) est la monnaie officielle des Comores, arrimé à l'euro.",category:'economie',difficulty:'debutant'),
    Question(id:'e002',text:"Quelle est la principale ressource économique des Comores ?",options:["Le pétrole","L'agriculture et la pêche","Le tourisme","L'industrie minière"],correctIndex:1,explanation:"L'agriculture (ylang-ylang, vanille, girofle) et la pêche sont les principales ressources des Comores.",category:'economie',difficulty:'confirme'),
    Question(id:'e003',text:"Quelle est la population approximative des Comores ?",options:["300 000","500 000","800 000","1 200 000"],correctIndex:2,explanation:"La population des Comores est d'environ 800 000 à 900 000 habitants.",category:'economie',difficulty:'confirme'),
    Question(id:'p001',text:"En quelle année les Comores ont-elles participé pour la première fois à la CAN ?",options:["2019","2021","2022","2023"],correctIndex:2,explanation:"Les Comores ont participé pour la première fois à la CAN en janvier 2022 (Cameroun), atteignant les huitièmes de finale.",category:'personnages',difficulty:'confirme'),
    Question(id:'p002',text:"Quel est le surnom de l'équipe nationale de football des Comores ?",options:["Les Lions","Les Cœlacanthes","Les Aigles","Les Éléphants"],correctIndex:1,explanation:"L'équipe nationale des Comores est surnommée 'Les Cœlacanthes', poisson emblématique des eaux comoriennes.",category:'personnages',difficulty:'confirme'),
    Question(id:'p003',text:"Quel philosophe-écrivain comorien est connu pour ses œuvres sur l'identité insulaire ?",options:["Mohamed Toihiri","Nassur Attoumani","Said Ahmed","Ali Zamir"],correctIndex:1,explanation:"Nassur Attoumani est un auteur comorien reconnu pour ses pièces de théâtre et romans sur la culture comorienne.",category:'personnages',difficulty:'expert'),
  ];

  static const Map<String, Map<String, dynamic>> categories = {
    'histoire':     {'name': 'Histoire des Comores',   'icon': '📜', 'color': 0xFF1565C0, 'count': 8},
    'géographie':   {'name': 'Géographie',              'icon': '🗺️', 'color': 0xFF009A44, 'count': 9},
    'culture':      {'name': 'Culture générale',        'icon': '🎭', 'color': 0xFF6A1B9A, 'count': 7},
    'institutions': {'name': 'Institutions',            'icon': '🏛️', 'color': 0xFF00838F, 'count': 4},
    'economie':     {'name': 'Économie & Société',      'icon': '💰', 'color': 0xFFE65100, 'count': 3},
    'personnages':  {'name': 'Personnages célèbres',    'icon': '⭐', 'color': 0xFFC62828, 'count': 3},
  };

  static const List<AcademyCourse> academyCourses = [
    AcademyCourse(id:'hist', name:'Histoire',     icon:'📜', lessonCount:8,  completedCount:3, color:0xFF1565C0),
    AcademyCourse(id:'geo',  name:'Géographie',   icon:'🗺️', lessonCount:6,  completedCount:2, color:0xFF009A44),
    AcademyCourse(id:'inst', name:'Institutions', icon:'🏛️', lessonCount:5,  completedCount:1, color:0xFF00838F),
    AcademyCourse(id:'cult', name:'Culture',      icon:'🎭', lessonCount:7,  completedCount:4, color:0xFF6A1B9A),
    AcademyCourse(id:'pers', name:'Personnalités',icon:'⭐', lessonCount:4,  completedCount:0, color:0xFFC62828),
    AcademyCourse(id:'eco',  name:'Économie',     icon:'💰', lessonCount:5,  completedCount:0, color:0xFFE65100),
  ];

  static const List<Map<String, dynamic>> lessons = [
    {'id':'l01','title':'Les premiers habitants','category':'hist','summary':'Les premières populations des Comores sont arrivées vers le Ve siècle, mélangeant des origines africaines, arabes, malgaches et indonésiennes. Cette diversité forme l\'identité unique comorienne.','keyPoints':['Peuplement vers le Ve siècle','Origines africaines, arabes et malgaches','Commerce de l\'Océan Indien','Fondation des premières cités-États'],'isCompleted':true,'isLocked':false},
    {'id':'l02','title':'Les sultans comoriens','category':'hist','summary':'Les Comores étaient organisées en sultanats indépendants. Chaque île avait ses propres sultans qui se disputaient le pouvoir. Cette période marqua profondément la culture politique comorienne.','keyPoints':['Sultanats indépendants par île','Rivalités entre sultans','Influence arabe et islamique','Commerce florissant avec l\'Inde et l\'Afrique'],'isCompleted':true,'isLocked':false},
    {'id':'l03','title':'La colonisation française','category':'hist','summary':'En 1841, les Comores deviennent officiellement un protectorat français. La France imposa son autorité sur l\'archipel, modifiant profondément la structure politique, économique et sociale.','keyPoints':['1841 : Traité de protectorat avec la France','Administration coloniale mise en place','Impôts et nouvelles lois','Influence culturelle et religieuse'],'isCompleted':true,'isLocked':false},
    {'id':'l04','title':'La résistance comorienne','category':'hist','summary':'Face à la colonisation, des mouvements de résistance ont émergé. Les Comoriens ont lutté pour préserver leur identité culturelle et leurs droits malgré la domination française.','keyPoints':['Résistances locales','Préservation de la langue et culture','Naissance du nationalisme','Figures de la résistance'],'isCompleted':false,'isLocked':false},
    {'id':'l05','title':'La voie vers l\'indépendance','category':'hist','summary':'Après des années de lutte, les Comores ont organisé un référendum en décembre 1974. La majorité a voté pour l\'indépendance, sauf Mayotte qui a choisi de rester française.','keyPoints':['Référendum de 1974','Résultat : majorité pour l\'indépendance','Mayotte vote non','Tensions avec la France'],'isCompleted':false,'isLocked':false},
    {'id':'l06','title':'L\'indépendance de 1975','category':'hist','summary':'Le 6 juillet 1975, Ahmed Abdallah proclame unilatéralement l\'indépendance des Comores. Ce moment historique marque la naissance de la République Fédérale Islamique des Comores.','keyPoints':['6 juillet 1975 : proclamation','Ahmed Abdallah premier président','Reconnaissance internationale','Exclusion de Mayotte'],'isCompleted':false,'isLocked':false},
    {'id':'l07','title':'Les présidents des Comores','category':'hist','summary':'Depuis 1975, les Comores ont connu de nombreux présidents et coups d\'état. La vie politique a été marquée par une instabilité récurrente avant la Constitution de 2001.','keyPoints':['Ahmed Abdallah (1975-1989)','Ali Soilihi (coup de 1975)','Djohar et Azali','Constitution de 2001'],'isCompleted':false,'isLocked':true},
    {'id':'l08','title':'Les défis contemporains','category':'hist','summary':'Aujourd\'hui, les Comores font face à des défis économiques, politiques et climatiques. Le pays cherche à se développer tout en préservant son identité culturelle unique.','keyPoints':['Développement économique','Défi climatique','Diaspora importante','Relations avec Mayotte'],'isCompleted':false,'isLocked':true},
    {'id':'g01','title':'L\'archipel des Comores','category':'geo','summary':'Les Comores forment un archipel volcanique de 4 îles dans l\'Océan Indien, entre Madagascar et la côte africaine du Mozambique.','keyPoints':['4 îles principales','Origine volcanique','Océan Indien','Canal du Mozambique'],'isCompleted':true,'isLocked':false},
    {'id':'g02','title':'La Grande Comore (Ngazidja)','category':'geo','summary':'La Grande Comore est la plus grande île des Comores. Elle abrite le mont Karthala, l\'un des volcans les plus actifs du monde, et la capitale Moroni.','keyPoints':['Plus grande île : 1 148 km²','Mont Karthala : 2 361 m','Capitale : Moroni','Volcans actifs'],'isCompleted':true,'isLocked':false},
    {'id':'g03','title':'Anjouan (Ndzuani)','category':'geo','summary':'Anjouan est la deuxième île des Comores, connue pour ses parfums et sa nature luxuriante. Sa capitale Mutsamudu est une ville historique avec une ancienne médina.','keyPoints':['Superficie : 424 km²','Capitale : Mutsamudu','Montagne Ntringui','Ylang-ylang et clou de girofle'],'isCompleted':false,'isLocked':false},
    {'id':'g04','title':'Mohéli (Mwali)','category':'geo','summary':'Mohéli est la plus petite île des Comores, réputée pour sa nature préservée, ses tortues marines et son parc marin national.','keyPoints':['Plus petite île : 290 km²','Capitale : Fomboni','Parc marin national','Tortues marines'],'isCompleted':false,'isLocked':false},
    {'id':'g05','title':'Le climat et la nature','category':'geo','summary':'Les Comores bénéficient d\'un climat tropical humide avec deux saisons. La biodiversité est exceptionnelle avec de nombreuses espèces endémiques.','keyPoints':['Climat tropical humide','Saison des pluies et sèche','Espèces endémiques','Récifs coralliens'],'isCompleted':false,'isLocked':false},
    {'id':'g06','title':'Les ressources naturelles','category':'geo','summary':'Les Comores possèdent des ressources marines abondantes, des terres agricoles fertiles et un potentiel touristique important.','keyPoints':['Pêche artisanale','Agriculture : ylang-ylang, vanille','Tourisme en développement','Eau douce limitée'],'isCompleted':false,'isLocked':true},
  ];

  static const List<BadgeModel> badges = [
    BadgeModel(id:'debutant',    name:'Débutant',    description:'Réponds à 10 questions',  icon:'🥉', category:'tous',        requiredCount:10),
    BadgeModel(id:'connaisseur', name:'Connaisseur', description:'Réponds à 100 questions', icon:'🥈', category:'tous',        requiredCount:100),
    BadgeModel(id:'expert',      name:'Expert',      description:'Réponds à 500 questions', icon:'🥇', category:'tous',        requiredCount:500),
    BadgeModel(id:'maitre',      name:'Maître',      description:'Réponds à 1000 questions',icon:'💎', category:'tous',        requiredCount:1000),
    BadgeModel(id:'geographe',   name:'Géographe',   description:'Score 100% en géographie',icon:'🌍', category:'géographie',  requiredCount:1),
    BadgeModel(id:'historien',   name:'Historien',   description:'Score 100% en histoire',  icon:'📚', category:'histoire',    requiredCount:1),
    BadgeModel(id:'culturel',    name:'Culturel',    description:'Score 100% en culture',   icon:'🎭', category:'culture',     requiredCount:1),
    BadgeModel(id:'assidu',      name:'Assidu',      description:'7 jours consécutifs',     icon:'🔥', category:'daily',       requiredCount:7),
    BadgeModel(id:'dueliste',    name:'Dueliste',    description:'Gagne 10 duels',          icon:'⚔️', category:'duel',        requiredCount:10),
    BadgeModel(id:'invincible',  name:'Invincible',  description:'Gagne 50 duels',          icon:'🛡️', category:'duel',        requiredCount:50),
  ];

  static const List<LeaderboardEntry> leaderboard = [
    LeaderboardEntry(rank:1,  username:'Ahmed S.',   xp:45230, level:18, avatarIndex:'1'),
    LeaderboardEntry(rank:2,  username:'Madi',       xp:38750, level:15, avatarIndex:'2', isCurrentUser:true),
    LeaderboardEntry(rank:3,  username:'Fatima A.',  xp:32180, level:13, avatarIndex:'6'),
    LeaderboardEntry(rank:4,  username:'Soule Y.',   xp:29865, level:12, avatarIndex:'3'),
    LeaderboardEntry(rank:5,  username:'Anli M.',    xp:28120, level:11, avatarIndex:'7'),
    LeaderboardEntry(rank:6,  username:'Mounir B.',  xp:26540, level:10, avatarIndex:'5'),
    LeaderboardEntry(rank:7,  username:'Said O.',    xp:21300, level:9,  avatarIndex:'4'),
    LeaderboardEntry(rank:8,  username:'Nawal K.',   xp:18900, level:8,  avatarIndex:'8'),
  ];

  static List<Question> getRandom(int count, {String? category, String? difficulty}) {
    var list = questions.toList();
    if (category != null) list = list.where((q) => q.category == category).toList();
    if (difficulty != null) list = list.where((q) => q.difficulty == difficulty).toList();
    list.shuffle();
    return list.take(count.clamp(1, list.length)).toList();
  }
}
