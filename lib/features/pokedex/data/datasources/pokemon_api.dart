import 'package:dio/dio.dart';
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
}
