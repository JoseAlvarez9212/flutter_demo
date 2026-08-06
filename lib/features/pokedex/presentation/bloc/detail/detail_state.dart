import 'package:equatable/equatable.dart';
import 'package:flutter_demo/core/error/failures.dart';
import 'package:flutter_demo/features/pokedex/domain/entities/pokemon_datail.dart';

class DetailState extends Equatable {
  final bool isLoading;
  final PokemonDetail? pokemonDetail;
  final Failure? failure;

  const DetailState({this.isLoading = false, this.pokemonDetail, this.failure});

  bool get isSuccess => pokemonDetail != null;
  bool get isError => failure != null;
  bool get isInitial => !isLoading && pokemonDetail == null && failure == null;

  DetailState copyWith({
    bool? isLoading,
    PokemonDetail? pokemonDetail,
    Failure? failure,
  }) {
    return DetailState(
      isLoading: isLoading ?? this.isLoading,
      pokemonDetail: pokemonDetail ?? this.pokemonDetail,
      failure: failure ?? this.failure,
    );
  }

  DetailState toLoading() => copyWith(isLoading: true, failure: null);
  DetailState toSuccess(PokemonDetail pokemonDetail) =>
      copyWith(isLoading: false, pokemonDetail: pokemonDetail, failure: null);
  DetailState toError(Failure failure) =>
      copyWith(isLoading: false, failure: failure);

  @override
  List<Object?> get props => [isLoading, pokemonDetail, failure];
}
