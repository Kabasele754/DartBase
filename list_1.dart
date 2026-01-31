void main() {

  //  Declaration de la liste
  // index             0,1,2,3
  List<int> nombres = [1,2,3,4];
  print(nombres.length); // la taille
  print(nombres[0]); // indexation
  print(nombres.reversed); // inverser l'ordre

  // Modifier une liste
  nombres.add(6); // ajouter une valeur dans la liste
  print(nombres);
  nombres.remove(1); // Effacer la valeur
  print(nombres);

  nombres.forEach((i){
    print(i);

  });

  for (var nb in nombres){
    print(nb);
  }
  
}