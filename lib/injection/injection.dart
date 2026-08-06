

import 'package:dio/dio.dart';
import 'package:flutter_demo/core/network/dio_client.dart';
import 'package:flutter_demo/features/pokedex/data/datasources/pokemon_api.dart';
import 'package:flutter_demo/features/pokedex/data/repositories/pokemon_repository_impl.dart';
import 'package:flutter_demo/features/pokedex/domain/repositories/pokemon_repository.dart';
import 'package:flutter_demo/features/pokedex/domain/usecases/get_pokemon_detail_usecase.dart';
import 'package:flutter_demo/features/pokedex/domain/usecases/get_pokemon_list_usecase.dart';
import 'package:flutter_demo/features/pokedex/presentation/bloc/detail/detail_bloc.dart';
import 'package:flutter_demo/features/pokedex/presentation/bloc/home/home_bloc.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  // Core - Dio Client
  getIt.registerLazySingleton<DioClient>(() => DioClient());
  getIt.registerLazySingleton<Dio>(() => getIt<DioClient>().dio);

  // Register your dependencies here
  getIt.registerLazySingleton<PokemonApi>(() => PokemonApi(getIt<Dio>()));
  getIt.registerLazySingleton<PokemonRepository>(() => PokemonRepositoryImpl(getIt<PokemonApi>()));
  getIt.registerLazySingleton<GetPokemonListUseCase>(() => GetPokemonListUseCase(getIt<PokemonRepository>()));
  getIt.registerFactory<HomeBloc>(() => HomeBloc(getIt<GetPokemonListUseCase>()));

  getIt.registerLazySingleton<GetPokemonDetailUseCase>(() => GetPokemonDetailUseCase(getIt<PokemonRepository>()));
  getIt.registerFactory<DetailBloc>(() => DetailBloc(getIt<GetPokemonDetailUseCase>()));
}