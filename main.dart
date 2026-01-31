
import 'etudiants/etudiant.dart' show Etudiant, lireInt, lireNoteSur20, lireTexte, trouverParId;

void demoBases() {

  List<String> noms = ['Pascal', 'David','Jean', 'Raphael'];

  print("\nList etudiants: $noms");
  noms.add('Marie');
  print('Apres ajout: $noms');

  print('Pacours de la liste:');
  for(final n in noms){
    print('_$n');
  }

  // Map(Dictionaire)
  Map<String,double> moyennes={
    'Pascal':14.5,
    'David':12.0,
    'Jean':10.5,
    'Raphael':8.5
  };


  print("Dictionnaire nom -> Noyenne:");

  moyennes.forEach((nom, m)=> print('_$nom: $m'));

  // moyennes.forEach((nom, m){
  //     print('_$nom: $m')
  // });

}

  void afficherMenu(){
    print("\n ===============================");
    print("Menu - Gestion des etudiant");
    print("==================================");

    print("1. Ajouter un etudiant");
    print("2. Lister tous les etudiants");
    print("3. Rechercher un etudiant par ID");
    print("4. Supprimer un etudiant par ID");
    print("5. Satistiques");
    print("0. Quitter");
  }


  Etudiant saisirEtudiant({required Set<int> idsDejaUtilises}){

    int id;

    while (true){
      id = lireInt("Id de l'etudiant: "); 
      if (!idsDejaUtilises.contains(id)) break;
      print("Cet ID exist deja. choisssez un autre ID");
    }



  final nom = lireTexte("Nom de l'etudiant: ");

  int age;

  while(true){
    age = lireInt("Age: ");
    if (age>0 && age <130) break;
    print("Age invalide");
  }

  final nbNotes = lireInt("Nombre de notes saisir: ");
  final notes = <double>[];

  for (int i =0; i< nbNotes; i++){
    final note= lireNoteSur20("Note ${i +1} (0..20): ");
    notes.add(note);


  }
  return Etudiant(id: id, nom: nom, age: age, notes: notes);
  }


  void listerEtudiants(List<Etudiant> etudiants){

    for (final e in etudiants){
         e.afficherInfos();
    }
  }


  void statistiques(List<Etudiant> etudiants){
    double sommeMoyenne = 0;
    Etudiant best = etudiants.first;
    Etudiant worst = etudiants.first;

    for ( final e in etudiants){
      final m = e.calculerMoyenne();
      sommeMoyenne += m;

      if (m> best.calculerMoyenne()) best=e;
      if (m< worst.calculerMoyenne()) worst=e;
    }

    final MoyenneClass = sommeMoyenne /etudiants.length;

    print("\n------ Statistiques-----");
    print("Total etudiants: ${etudiants.length}");
    print("Moyenns Generale de classe: ${MoyenneClass.toStringAsFixed(2)}");
    print("Meilleur moyenne: ${best.calculerMoyenne().toStringAsFixed(2)} (${best.nom})");
    print("PPlus faible moyenne: ${worst.calculerMoyenne().toStringAsFixed(2)} (${worst.nom})");

  }
  



void main() {
  // demonstraction

  // demoBases();

  // partie classe + objet + menu
  final etudiants = <Etudiant>[
    Etudiant(id: 1, nom: "Pascal", age: 23, notes: [14, 12,16]),
     Etudiant(id: 2, nom: "David", age: 25, notes: [10, 16,18]),
      Etudiant(id: 3, nom: "Jean", age: 26, notes: [11, 10,15]),
       Etudiant(id: 4, nom: "Raphael", age: 18, notes: [8, 10,16]),
  ];

  //  menu
  while(true){
    afficherMenu();

    final choix = lireTexte("choix: ");

    if (choix=="0"){
      print("Fin du programme. Au revoir");
      break;
    }

    switch(choix){

      case "1":
      final ids = etudiants.map((e) =>e.id).toSet();
      final e = saisirEtudiant(idsDejaUtilises: ids);
      etudiants.add(e);
      print("Etdiants ajouter.");
      break;

      case "2":
      listerEtudiants(etudiants);
      break;

      case "3":
      final id = lireInt("Entrez l'ID a rechercher");
      final e = trouverParId(etudiants, id);
      if (e == null){
        print("Aucun etudiant trouver par cet ID: $id");
      }
      else{
        print("Etudiant trouve :");
        e.afficherInfos();
      }
      break;

      case "4":
      final id = lireInt("Entrez l'ID a supprimer");
      final avant = etudiants.length;
      etudiants.removeWhere((e) => e.id ==id);
      if (etudiants.length < avant){
        print("Etudiant suprime");

      }
      else{
        print("Aucun etudiant avec l'ID %=$id");
      }
      break;

      case "5":
      statistiques(etudiants);
      break;

      default:
      print("Choix invalide. Reessaye");

    }

  }
}