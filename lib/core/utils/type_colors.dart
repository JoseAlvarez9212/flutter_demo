import 'package:flutter/material.dart';

Color typeColor(String type) {
  switch (type) {
    case "normal":   return Colors.grey;
    case "fire":     return Colors.red;
    case "water":    return Colors.blue;
    case "electric": return Colors.yellow.shade700;
    case "grass":    return Colors.green;
    case "ice":      return Colors.cyan;
    case "fighting": return Colors.brown;
    case "poison":   return Colors.purple;
    case "ground":   return Colors.orange.shade700;
    case "flying":   return Colors.indigo.shade300;
    case "psychic":  return Colors.pink;
    case "bug":      return Colors.lightGreen.shade700;
    case "rock":     return Colors.grey.shade700;
    case "ghost":    return Colors.deepPurple;
    case "dragon":   return Colors.indigo;
    case "dark":     return Colors.black87;
    case "steel":    return Colors.blueGrey;
    case "fairy":    return Colors.pinkAccent;
    default:         return Colors.teal;
  }
}