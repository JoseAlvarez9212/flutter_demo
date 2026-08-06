import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_demo/core/error/failures.dart';
import 'package:flutter_demo/features/pokedex/data/datasources/pokemon_api.dart';
import 'package:flutter_demo/features/pokedex/domain/entities/pokemon.dart';
import 'package:flutter_demo/features/pokedex/domain/entities/pokemon_datail.dart';
import 'package:flutter_demo/features/pokedex/domain/repositories/pokemon_repository.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonApi _pokemonApi;

  PokemonRepositoryImpl(this._pokemonApi);

  @override
  Future<Either<Failure, List<Pokemon>>> getPokemonList({
    int limit = 20,
    int offset = 0,
  }) async {
    try {
      final response = await _pokemonApi.getPokemons(limit, offset);
      final pokemonList = response.results
          .map((item) => item.toEntity())
          .toList();
      return Right(pokemonList);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout ||
          e.type == DioExceptionType.sendTimeout) {
        return const Left(
          NetworkFailure(
            "Connection timed out. Please check your internet connection.",
          ),
        );
      } else if (e.response?.statusCode != null &&
          e.response!.statusCode! >= 500) {
        return const Left(ServerFailure('Server error'));
      }
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, PokemonDetail>> getPokemonDetail(int id) async {
    try {
      final response = await _pokemonApi.getPokemonDetail(id);
      return Right(response.toEntity());
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return const Left(NetworkFailure('Connection timeout'));
      }
      if (e.response?.statusCode == 404) {
        return const Left(ServerFailure('Pokémon not found'));
      }
      if (e.response?.statusCode != null && e.response!.statusCode! >= 500) {
        return const Left(ServerFailure('Server error'));
      }
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
