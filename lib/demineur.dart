import 'dart:io';
import 'dart:math';

void afficherGrilleTest(int largeurGrille, int hauteurGrille, List<int> grille,){
  stdout.writeln("        a   b   c   d   e   f   g   h");
  stdout.writeln("      ---------------------------------");
  var numCol = 1;
  for(var i=0;i<grille.length; i++){
    if (i  % largeurGrille == 0){
      stdout.write("$numCol     ");
      numCol +=1;
    }
    stdout.write("| ${grille[i]} ");
    if(i % largeurGrille == largeurGrille - 1){
        stdout.write("|\n      ---------------------------------\n");
    }
  }
}

void afficherGrille(int largeurGrille, int hauteurGrille, List<int> grille, List<bool> cellulesActives){
  stdout.writeln("        a   b   c   d   e   f   g   h");
  stdout.writeln("      ---------------------------------");
  var numCol = 1;
  for(var i=0;i<grille.length; i++){
    if (i  % largeurGrille == 0){
      stdout.write("$numCol     ");
      numCol +=1;
    }
    stdout.write(cellulesActives[i]?"| ${grille[i]} ": "| X ");
    if(i % largeurGrille == largeurGrille - 1){
        stdout.write("|\n      ---------------------------------\n");
    }
  }
}

List<int> genererGrille(int largeurGrille, int hauteurGrille, int nombreMine){
  final taillegrille = largeurGrille * hauteurGrille;
  final grille = List<int>.generate(taillegrille, (i) => 0 );
  final random = Random();
  var minesPlaces = 0;
  var index = 0;

  while(minesPlaces < nombreMine){
    if(grille[index] != -1){
      grille[index] = random.nextInt(8) - 1; // Nous tentons de placer de facon aleatoire
      if (grille[index] == -1){
        minesPlaces++;// si la mine est placee, nous incrementons le  compteur a 0
      }
    }
  index++;
  if(index == taillegrille){
    index = 0; //Nous reinitialisons le compteur de la grille pour le  cas ou il y a un nombre insuffisant
    }
  }
  
  for(var i=0; i < taillegrille; i++){
    if (grille[i] == -1) continue;
    var y = i % largeurGrille;
    var x = i ~/ largeurGrille; 

    var minesComptes = 0;

    for(var dx = -1; dx <= 1; dx++){
      for(var dy = -1; dy <= 1; dy ++){
        if(dx == 0 && dy == 0) continue;
        var nx = x + dx;
        var ny = x + dy;

        if (ny >= 0 && ny < largeurGrille && nx >= 0 && nx  < hauteurGrille){
          var nouvelIndex = nx * largeurGrille + ny; 
          if (grille[nouvelIndex] == -1) minesComptes++;
        }
      }
    }
    grille[i] = minesComptes;
  }
  return grille;
}