import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_demo/core/error/failures.dart';
import 'package:flutter_demo/features/pokedex/domain/entities/pokemon_datail.dart';
import 'package:flutter_demo/features/pokedex/domain/repositories/pokemon_repository.dart';


abstract class UseCase<Type, Params> {
  Future<Either<Failure, Type>> call(Params params);
}

class GetPokemonDetailUseCase
    implements UseCase<PokemonDetail, PokemonDetailParams> {
  final PokemonRepository repository;

  GetPokemonDetailUseCase(this.repository);

  @override
  Future<Either<Failure, PokemonDetail>> call(
    PokemonDetailParams params,
  ) async {
    return await repository.getPokemonDetail(params.id);
  }
}

class PokemonDetailParams extends Equatable {
  final int id;

  const PokemonDetailParams({required this.id});

  @override
  List<Object> get props => [id];
}