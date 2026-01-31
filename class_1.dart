// Programmation orientee objet

// ce qu'est-ce qu'une classe?

// une classe c'est un modele qui permet de representer un objet reel ou logique

// Un objet c'est une instance d'une classe
// un objet est creer a partir d'une classe

// Objet Reel 

class Etudiant{
  // propriete
  String nom;
  int age;
 // constucteur
 Etudiant(this.nom, this.age);

 void sePresenter(){
  print("Bonjour Je m'appelle, $nom et j'ai $age ans");
 }

 
}

void main(List<String> args) {

  // creer un objet

List<int> age =[23,45,6];
List<String> nom = ["Jean", "Pascal","Raphael"];

Etudiant e1 = Etudiant("Alice", 20);

print(age);
print(nom);

e1.sePresenter();
  
}