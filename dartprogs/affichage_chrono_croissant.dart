import 'dart:async';
void main(){
  for(int i=0;i<5;i++){
    print("hello $i");
    print(i);
  }

  //Ecrire un programme  qui affiche un message chaque seconde pendant dix  secondes
  int i=1;
  //syntaxe  Timer.periodic(Duration duration, void Function(Timer) callback) 
  Timer.periodic(Duration(seconds: 1),(timer) {
   if(i<=10){
      print("$i seconde(s)");
      i++;
    } else
    timer.cancel();
  }); 

}

/*Rôle
La méthode Timer.periodic permet de créer un timer répétitif.
Elle exécute une fonction à intervalles de temps réguliers jusqu’à ce que le timer soit annulé.

 Contrairement à Timer() simple, celui-ci ne s’arrête pas tout seul.

 Timer.periodic(Duration duration, void Function(Timer timer) callback)
 -Duration duration
Représente l’intervalle de temps entre deux exécutions.
- callback
Fonction appelée à chaque intervalle.
Elle reçoit un objet Timer en paramètre.
Cet objet permet par exemple d’arrêter le timer avec cancel().
 */

/*Timer.cancel
 Rôle
La méthode cancel() sert à arrêter définitivement un timer (simple ou périodique).

Une fois annulé :
le timer ne déclenche plus aucune action
il ne peut pas être redémarré */