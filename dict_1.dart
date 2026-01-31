void main() {

  // Dictionnaire ou Map
  //  key(indice)  valeur
  Map<String, int> notes = {
    "Math": 15,
    "Informatique": 18,
    "Physique": 14
  };

  print(notes);

  print(notes["Math"]); //15

  // Modifier 
  //   ajouter  
  notes["Chimie"]=13;
  notes["Math"] = 16;

  print(notes);

  print("===========Boucle==========");

  // parcourir une Map une boucle
  notes.forEach((key, value){

    print("$key : $value");

  });
  
}