import 'dart:io';

import 'package:ansicolor/ansicolor.dart';

void afficherGrille(int largeurGrille, int hauteurGrille, List<int> grille,){
  stdout.writeln("        a   b   c   d   e   f   g   h");
  stdout.writeln("      ---------------------------------");
  var numCol = 1;
  for(var i=0;i<grille.length; i++){
    if (i  % largeurGrille == 0){
      stdout.write("$numCol     ");
      numCol +=1;
    }
    stdout.write("| X ");
    if(i % largeurGrille == largeurGrille - 1){
        stdout.write("|\n      ---------------------------------\n");
    }
  }
}
void main(List<String> arguments) {
  var execution = true;
  String? choixUtilisateur;
  int largeurGrille = 8;
  int hauteurGrille = 8;
  int taillegrille = largeurGrille * hauteurGrille;

  final penVert = AnsiPen()..green();

  var grille = List<int>.generate(taillegrille, (i) => 0 );

  while(execution){
    stdout.write('\x1B[2]\x1B[0;OH');
    print("-=-=-=-=-=-=-=-=-=-");
    print("-   DIMINUER      -");
    print("-=-=-=-=-=-=-=-=-=-");
    //TODO afficher le dernier coup joue ou un message de Game over
    if(choixUtilisateur != null){
          print("Dernier coup: $(penVert(choixUtilisateur)) ");
    }
    afficherGrille(largeurGrille, hauteurGrille, grille);
    //TODO afficher la grille
    //TODO informer  l'utilisateur qu'il peut joue
    stdout.write(penVert("Saissisez votre coup (cl) ou q pour quitter: "));
    choixUtilisateur = stdin.readLineSync();
    choixUtilisateur  = choixUtilisateur?.toLowerCase();
    execution = choixUtilisateur != "q";
    //TODO valider   si le choix de l'utilisateur est un coup  valide
  }
}
