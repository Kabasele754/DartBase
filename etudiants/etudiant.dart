import 'dart:io';

class Etudiant {

  final int id;
  final String nom;
  final int age;
  List<double> notes;

  Etudiant({
    required this.id,
    required this.nom,
    required this.age,
    required this.notes,
  });

  // La methode Calucl Moyenne

  double calculerMoyenne(){
    double somme = 0;

    for (final n in notes){
      somme +=n;
    }
     return somme / notes.length;
  }

  // La methode mention

  String mention(){
    final m = calculerMoyenne();
    if (m < 10) return "Ajourne";
    if (m < 12) return "Passable";
    if (m < 14) return "Bien";

    return "Tres bien";
  }

  // La metyhode Affiche

   void afficherInfos(){
    final m = calculerMoyenne();

    print("ID: $id | Nom : $nom | Age: $age | Notes: ${notes.map((e) => e.toStringAsFixed(1)).toList()} |"
          "Moyenne: ${m.toStringAsFixed(2)} | Mention: ${mention()}"
     );
   }


}


String lireTexte(String message){
    stdout.write(message);
    return stdin.readLineSync()?.trim() ?? "";
   }

int lireInt(String message){
    while (true){
      final s = lireTexte(message);
      final v = int.tryParse(s);
      if (v != null) return v;
      print("Entre invalide. Veuillez entrer un entier");
    }
   }

double lireDouble(String message){

  while (true){
      final s = lireTexte(message);
      final v = double.tryParse(s.replaceAll(',', '.')); // 10,5 = 10.5
      if (v != null) return v;
      print("Entre invalide. Veuillez entrer un nombre (ex 12.5)");
    }
 
}


double lireNoteSur20(String message){
  while(true){
    final n = lireDouble(message);
    if (n>=0 && n<=20) return n;
    print("Note invalide. La note doit etre entre 0 et 20");
  }
}


Etudiant? trouverParId(List<Etudiant> etudiants, int id){
  for (final e in etudiants){
    if (e.id == id) return e;
  }
  return null;
}