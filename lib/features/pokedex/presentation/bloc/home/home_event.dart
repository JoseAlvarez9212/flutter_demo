
import 'package:equatable/equatable.dart';

abstract class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

class LoadPokemonList extends HomeEvent {
  const LoadPokemonList();
}

class LoadMorePokemonList extends HomeEvent {
  const LoadMorePokemonList();
}

class SearchPokemonList extends HomeEvent {
  final String query;
  const SearchPokemonList(this.query);
}