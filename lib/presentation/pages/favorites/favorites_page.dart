import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/scenario.dart';
import '../../bloc/scenario/scenario_bloc.dart';
import '../../bloc/favorites/favorites_bloc.dart';
import '../../widgets/common/scenario_card.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    super.initState();
    context.read<ScenarioBloc>().add(const LoadAllScenarios());
    context.read<FavoritesBloc>().add(const LoadFavorites());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Skenario Favorit'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: BlocBuilder<FavoritesBloc, FavoritesState>(
        builder: (context, favoritesState) {
          if (favoritesState is FavoritesLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (favoritesState is FavoritesLoaded) {
            if (favoritesState.favoriteIds.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 64,
                      color: AppTheme.textSecondary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Belum ada favorit',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Tap ikon hati pada skenario untuk menambahkan',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ],
                ),
              );
            }

            return BlocBuilder<ScenarioBloc, ScenarioState>(
              builder: (context, scenarioState) {
                if (scenarioState is ScenarioLoaded) {
                  final favoriteScenarios = scenarioState.scenarios
                      .where((s) => favoritesState.favoriteIds.contains(s.id))
                      .toList();

                  return ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: favoriteScenarios.length,
                    itemBuilder: (context, index) {
                      final scenario = favoriteScenarios[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: ScenarioCard(
                          scenario: scenario,
                          isFavorite: true,
                          onTap: () => context.push('/scenario-detail/${scenario.id}'),
                          onFavoriteToggle: () {
                            context.read<FavoritesBloc>().add(
                              RemoveFromFavorites(scenarioId: scenario.id),
                            );
                          },
                        ),
                      );
                    },
                  );
                }
                return const Center(child: CircularProgressIndicator());
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}