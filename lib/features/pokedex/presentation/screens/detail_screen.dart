import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_demo/core/utils/type_colors.dart';
import 'package:flutter_demo/features/pokedex/presentation/bloc/detail/detail_bloc.dart';
import 'package:flutter_demo/features/pokedex/presentation/bloc/detail/detail_event.dart';
import 'package:flutter_demo/features/pokedex/presentation/bloc/detail/detail_state.dart';
import 'package:flutter_demo/injection/injection.dart';

@RoutePage()
class DetailScreen extends StatelessWidget {
  final int pokemonId;

  const DetailScreen({super.key, required this.pokemonId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<DetailBloc>()..add(LoadPokemonDetail(pokemonId)),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
    preferredSize: const Size.fromHeight(kToolbarHeight),
    child: BlocBuilder<DetailBloc, DetailState>(
            builder: (context, state) {
              if (state.isSuccess) {
                final pokemon = state.pokemonDetail!;
                final type = pokemon.types.first;

                return AppBar(
                  title: Text(pokemon.name.toUpperCase()),
                  backgroundColor: typeColor(type),
                );
              } else if (state.isLoading) {
                return AppBar(title: const Text("Cargando..."));
              } else {
                return AppBar(title: const Text("Detalle Pokémon"));
              }
            },
          ),
        ),
        body: BlocBuilder<DetailBloc, DetailState>(
          builder: (context, state) {
            if (state.isLoading){
              return const Center(child: CircularProgressIndicator());
            }

            if(state.isError){
               return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      state.failure?.message ?? 'Error loading Pokémon details',
                      style: const TextStyle(color: Colors.red),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<DetailBloc>().add(
                          LoadPokemonDetail(pokemonId),
                        );
                      },
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            if(state.isSuccess){
              final pokemon = state.pokemonDetail!;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Imagen principal
                    SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: Image.network(
                        pokemon.imageUrl,
                        fit: BoxFit.contain,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) {
                            return child;
                          }
                          return const Center(child: CircularProgressIndicator());
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.error, color: Colors.red);
                        },
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Tipos
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [ Wrap(
                          spacing: 8,
                          children: pokemon.types
                              .map(
                                (type) =>
                                    _typeChip(type.toUpperCase(), typeColor(type)),
                              )
                              .toList(),                        
                      )
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Descripción
                    Text(
                      "About",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: typeColor(pokemon.types.first),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Datos básicos
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _infoCard("Weight", "${pokemon.weight/10} kg"),
                        _infoCard("Height", "${pokemon.height/10} m"),
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Habilidades
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            "Abilities",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: typeColor(pokemon.types.first),
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Center(
                          child: Wrap(
                            spacing: 8,
                            children: pokemon.abilities
                                .map(
                                  (type) =>
                                      _typeChip(type.toUpperCase(), typeColor(pokemon.types.first)),
                                )
                                .toList(),                        
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 30),

                    // Stats
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Text(
                            "Base Stats",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: typeColor(pokemon.types.first),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...pokemon.stats.entries.map((entry){
                          final statName = entry.key.toUpperCase();
                          final statValue = entry.value; 
                          return _statRow(statName, statValue, typeColor(pokemon.types.first));  
                        }),
                      ],
                    ),
                  ],
                ),
              );
            }
            return const Center(child: Text('No data available'));
          },
        ),
      ),
    );
  }

  Widget _typeChip(String label, Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _infoCard(String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(color: Colors.black54)),
      ],
    );
  }

  Widget _statRow(String label, int value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 100, child: Text(label, style: const TextStyle(fontSize: 11))),
          Expanded(
            child: LinearProgressIndicator(
              value: value / 100,
              backgroundColor: Colors.grey.shade300,
              color: color,
            ),
          ),
          const SizedBox(width: 8),
          Text(value.toString()),
        ],
      ),
    );
  }
}