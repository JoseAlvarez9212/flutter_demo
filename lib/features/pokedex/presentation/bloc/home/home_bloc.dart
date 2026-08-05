import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_demo/features/pokedex/domain/usecases/get_pokemon_list_usecase.dart';
import 'package:flutter_demo/features/pokedex/presentation/bloc/home/home_event.dart';
import 'package:flutter_demo/features/pokedex/presentation/bloc/home/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetPokemonListUseCase getPokemonListUseCase;
  static const int _pageSize = 20;
  static const int _maxSize = 2000;

  HomeBloc(this.getPokemonListUseCase) : super(HomeState()) {
    on<LoadPokemonList>(_onLoadPokemonList);
    on<LoadMorePokemonList>(_onLoadMorePokemonList);
    on<SearchPokemonList>(_onSearchPokemonList);
  }

  Future<void> _onLoadPokemonList(
    LoadPokemonList event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.toLoading());

    final result = await getPokemonListUseCase(
      const PokemonListParams(limit: _pageSize, offset: 0),
    );

    result.fold(
      (failure) => emit(state.copyWith(failure: failure)),
      (pokemonList) => emit(state.toSuccess(pokemonList)),
    );
  }

  Future<void> _onLoadMorePokemonList(
    LoadMorePokemonList event,
    Emitter<HomeState> emit,
  ) async {
    if (state.hasReachedMax || state.isLoadingMore) return;

    emit(state.toLoadingMore());

    final result = await getPokemonListUseCase(
      PokemonListParams(limit: _pageSize, offset: state.currentOffset),
    );

    result.fold(
      (failure) => emit(state.toError(failure)),
      (pokemonList) => emit(state.toSuccessMore(pokemonList)),
    );
  }

  Future<void> _onSearchPokemonList(
    SearchPokemonList event,
    Emitter<HomeState> emit,
  ) async {
    emit(state.toLoading());

    final result = await getPokemonListUseCase(
      const PokemonListParams(limit: _maxSize, offset: 0),
    );

    final filteredList = result.map((pokemonList) => pokemonList
        .where((pokemon) =>
            pokemon.name.toLowerCase().contains(event.query.toLowerCase()))
        .take(_pageSize)
        .toList());

    filteredList.fold(
      (failure) => emit(state.copyWith(failure: failure)),
      (pokemonList) => emit(state.toSuccessSearch(pokemonList)),
    );
  }
}
