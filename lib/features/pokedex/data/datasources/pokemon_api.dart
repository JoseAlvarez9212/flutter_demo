import 'package:dio/dio.dart';
import 'package:flutter_demo/features/pokedex/data/models/pokemon_detail_response.dart';
import 'package:flutter_demo/features/pokedex/data/models/pokemon_list_response.dart';
import 'package:retrofit/retrofit.dart';

part 'pokemon_api.g.dart';

@RestApi(baseUrl: "https://pokeapi.co/api/v2")
abstract class PokemonApi {
  factory PokemonApi(Dio dio, {String baseUrl}) = _PokemonApi;

  @GET("/pokemon")
  Future<PokemonListResponse> getPokemons(
    @Query("limit") int limit,
    @Query("offset") int offset,
  );

  @GET("/pokemon")
  Future<PokemonListResponse> searchPokemons(
    @Query("name") String query
  );

  @GET('/pokemon/{id}')
  Future<PokemonDetailResponse> getPokemonDetail(@Path('id') int id);

  // @GET('/pokemon-species/{id}')
  // Future<PokemonDetailResponse> getPokemonSpecies(@Path('id') int id);
}
