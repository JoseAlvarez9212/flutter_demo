import 'package:dartz/dartz.dart';
import 'package:flutter_demo/core/error/failures.dart';
import 'package:flutter_demo/features/pokedex/domain/entities/pokemon.dart';
import 'package:flutter_demo/features/pokedex/domain/entities/pokemon_datail.dart';

abstract class PokemonRepository {
  Future<Either<Failure, List<Pokemon>>> getPokemonList({
    int limit = 20,
    int offset = 0,
  });

  Future<Either<Failure, PokemonDetail>> getPokemonDetail(int id);
}
