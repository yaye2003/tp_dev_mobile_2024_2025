void main(List<String> args){
  final List<String> jours=[];
  print("La liste est vide : ${jours.isEmpty}");
  jours.add("lundi");
  jours.add("Mardi");
  jours.add("Mercredi");
  print("$jours est de taille ${jours.length}");
  jours.addAll([
    "Jeudi","Vendredi","Samedi","Dimanche"
  ]);
  print("Les ${jours.length} de la semaine sont :$jours");
  print("${jours.first} -->${jours.last}");

  /*Créer une copie de la liste avec la méthode toList puis mélangez les éléments 
avec shuffle et concaténez-les avec la méthode join */
var ordrealeatoire=jours.toList(); //creation d'une copie de la liste
ordrealeatoire.shuffle(); //melange du contenu
print("Dans un ordre aleatoire :${ordrealeatoire}");
print("Liste vers csv :${jours.join(';')}");
print("Jours non tries ${ordrealeatoire}"); //avec sort on doit indiquer la fonction de comparaison
ordrealeatoire.sort((String str1,String str2)=>str1.compareTo((str2)));
ordrealeatoire.sort(); //par default le trie se fait par ordre alphabetique ou decroissante
print("Jours tries ${ordrealeatoire}");
var nombres=[13,4,15,6];
nombres.sort();
print("Nombres tries ${nombres}");
 //map permet d'executer des instructions sur chaque element
var nouveuxJours=jours.map((unJour){return unJour.toUpperCase();},).toList();
print("$jours -->$nouveuxJours");
//La méthode reduce permet de faire un traitement qui renvoie un élément de type élément de la liste. 
//La méthode .reduce sert à réduire une liste à une seule valeur en combinant ses éléments deux par deux avec une fonction que tu définis.
//Un Iterable en Dart est simplement une collection d’éléments que l’on peut parcourir un par un
final nombresReels=<double>[10,2,5,0.5];
var somme=nombresReels.reduce((value,element)=>value+element);
var moyenne=nombresReels.reduce((value,element)=>value +element / nombresReels.length);
var max=nombresReels.reduce((value,element)=>element>value?element:value);
var min=nombresReels.reduce((value,element)=>element<value?element :value);
print("Tableau -->$nombresReels");
print("Max :$max--Min:$min--Somme:$somme --Moyenne:$moyenne");

nombresReels.forEach((element){
  print("${2*element}");
});

print("---------------------");
for(var nb in nombresReels){
  print("${2*nb}");
}





}

/* 
 
clear() :Supprime **tous les éléments** de la liste. Après l’appel, la liste devient **vide** (longueur = 0).                                             
replaceRange(start, end, replacements): Remplace les éléments de la liste situés entre l’indice `start` (**inclus**) et `end` (**exclus**) par les éléments fournis dans `replacements`. 
remove(value): Supprime la **première occurrence** de l’élément `value` dans la liste. Retourne `true` si l’élément a été trouvé et supprimé, sinon `false`.    
removeAt(index):Supprime l’élément situé à l’indice `index` et retourne cet élément. Les éléments suivants sont décalés vers la gauche.                          
removeLast():Supprime et retourne le **dernier élément** de la liste. La liste ne doit pas être vide.                                                         
removeRange(start, end):Supprime tous les éléments compris entre l’indice `start` (**inclus**) et `end` (**exclus**) dans la liste.                                      

*/

/*

| `keys`                  | Retourne un **itérable contenant toutes les clés** du `Map`.                                                        |
| `values`                | Retourne un **itérable contenant toutes les valeurs** du `Map`.                                                     |
| `containsKey(key)`      | Vérifie si le `Map` **contient la clé donnée**. Retourne `true` si elle existe, sinon `false`.                      |
| `containsValue(value)`  | Vérifie si le `Map` **contient la valeur donnée**. Retourne `true` si elle existe, sinon `false`.                   |
| `clear()`               | Supprime **toutes les entrées** du `Map`, le rendant vide.                                                          |
| `removeWhere(test)`     | Supprime toutes les entrées pour lesquelles la fonction `test(clé, valeur)` retourne `true`.                        |
| `remove(key)`           | Supprime l’entrée associée à la clé donnée et retourne la valeur correspondante (ou `null` si la clé n’existe pas). |

 */