import 'package:equatable/equatable.dart';
import 'package:flutter_demo/core/error/failures.dart';
import 'package:flutter_demo/features/pokedex/domain/entities/pokemon.dart';

class HomeState extends Equatable {
  final bool isLoading;
  final bool isLoadingMore;
  final List<Pokemon>? pokemonList;
  final Failure? failure;
  final bool hasReachedMax;
  final int currentOffset;

  const HomeState({
    this.isLoading = false,
    this.isLoadingMore = false,
    this.pokemonList,
    this.failure,
    this.hasReachedMax = false,
    this.currentOffset = 0,
  });

  bool get isSuccess =>
      pokemonList != null && pokemonList!.isNotEmpty && failure == null;
  bool get isError => failure != null;
  bool get isInitial => !isLoading && pokemonList == null && failure == null;

  HomeState copyWith({
    bool? isLoading,
    bool? isLoadingMore,
    List<Pokemon>? pokemonList,
    Failure? failure,
    bool? hasReachedMax,
    int? currentOffset,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      pokemonList: pokemonList ?? this.pokemonList,
      failure: failure ?? this.failure,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      currentOffset: currentOffset ?? this.currentOffset,
    );
  }

  HomeState toLoading() => HomeState(
    isLoading: true,
    pokemonList: pokemonList,
    failure: failure,
    hasReachedMax: hasReachedMax,
    currentOffset: currentOffset,
  );

  HomeState toLoadingMore() => HomeState(
    isLoading: isLoading,
    isLoadingMore: true,
    pokemonList: pokemonList,
    failure: failure,
    hasReachedMax: hasReachedMax,
    currentOffset: currentOffset,
  );

  HomeState toSuccess(List<Pokemon> pokemonList) => HomeState(
    isLoading: false,
    isLoadingMore: false,
    pokemonList: pokemonList,
    failure: null,
    hasReachedMax: false,
    currentOffset: pokemonList.length,
  );

    HomeState toSuccessSearch(List<Pokemon> pokemonList) => HomeState(
    isLoading: false,
    isLoadingMore: false,
    pokemonList: pokemonList,
    failure: null,
    hasReachedMax: true,
    currentOffset: pokemonList.length,
  );

  HomeState toSuccessMore(List<Pokemon> newPokemonList) {
    final updatedList = List<Pokemon>.from(pokemonList ?? [])
      ..addAll(newPokemonList);
    return HomeState(
      isLoading: false,
      isLoadingMore: false,
      pokemonList: updatedList,
      failure: null,
      hasReachedMax: newPokemonList.isEmpty,
      currentOffset: updatedList.length,
    );
  }

  HomeState toError(Failure failure) => HomeState(
    isLoading: false,
    isLoadingMore: false,
    pokemonList: pokemonList,
    failure: failure,
    hasReachedMax: hasReachedMax,
    currentOffset: currentOffset,
  );

  @override
  List<Object?> get props => [
    isLoading,
    isLoadingMore,
    pokemonList,
    failure,
    hasReachedMax,
    currentOffset,
  ];
}
