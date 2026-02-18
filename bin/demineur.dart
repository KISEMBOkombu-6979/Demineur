import 'dart:io';
import 'dart:math';

import 'package:ansicolor/ansicolor.dart';
import 'package:demineur/demineur.dart';



void main(List<String> arguments) {
  var execution = true;
  String? choixUtilisateur;
  int largeurGrille = 8;
  int hauteurGrille = 8;
  int taillegrille = largeurGrille * hauteurGrille;
  int nombreMine = 8;

  //TODO  initialisation

  final penVert = AnsiPen()..green();

  var grille = genererGrille(largeurGrille,hauteurGrille, nombreMine);
  var cellulesActives = List<bool>.generate(taillegrille, (i) => false);

  while(execution){
    stdout.write('\x1B[2J\x1B[0;OH');
    print("-=-=-=-=-=-=-=-=-=-");
    print("-   DIMINUER      -");
    print("-=-=-=-=-=-=-=-=-=-");
    //TODO afficher le dernier coup joue ou un message de Game over
    if(choixUtilisateur != null){
          print("Dernier coup: ${penVert(choixUtilisateur)}");
    }
    afficherGrille(largeurGrille, hauteurGrille, grille,cellulesActives);
    //TODO afficher la grille
    //TODO informer  l'utilisateur qu'il peut joue
    stdout.write(penVert("Saissisez votre coup (cl) ou q pour quitter: "));
    choixUtilisateur = stdin.readLineSync();
    choixUtilisateur  = choixUtilisateur?.toLowerCase();
    if(choixUtilisateur == null){
      print("Erreur");
      continue;
    }
    execution = choixUtilisateur != "q";

    if(choixUtilisateur.length < 2) stdout.writeln("Choix invalid");

    var col = choixUtilisateur[0].codeUnitAt(0) - 97;
    var ligne = int.parse(choixUtilisateur[1]) - 1;
    var index = ligne * largeurGrille + col;

    if(index > taillegrille) {
    stdout.writeln("Choix invalid");
    continue;
    }
    cellulesActives[index] = true;
  }
}
