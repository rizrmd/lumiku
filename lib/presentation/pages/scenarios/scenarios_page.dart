import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/scenario.dart';
import '../../bloc/scenario/scenario_bloc.dart';
import '../../bloc/favorites/favorites_bloc.dart';
import '../../widgets/common/search_bar.dart';
import '../../widgets/common/scenario_card.dart';

class ScenariosPage extends StatefulWidget {
  const ScenariosPage({super.key});

  @override
  State<ScenariosPage> createState() => _ScenariosPageState();
}

class _ScenariosPageState extends State<ScenariosPage> {
  final TextEditingController _searchController = TextEditingController();
  AgeCategory? _selectedAgeCategory;
  EmotionalIntensity? _selectedIntensity;

  @override
  void initState() {
    super.initState();
    context.read<ScenarioBloc>().add(const LoadAllScenarios());
    context.read<FavoritesBloc>().add(const LoadFavorites());
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Skenario'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search and Filter Section
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CustomSearchBar(
                  hintText: 'Cari skenario...',
                  controller: _searchController,
                  onChanged: (query) {
                    if (query.isEmpty) {
                      context.read<ScenarioBloc>().add(const LoadAllScenarios());
                    } else {
                      context.read<ScenarioBloc>().add(SearchScenarios(query: query));
                    }
                  },
                ),
                const SizedBox(height: 12),
                // Filter Chips
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip(
                        label: 'Semua Usia',
                        isSelected: _selectedAgeCategory == null,
                        onSelected: (selected) {
                          setState(() {
                            _selectedAgeCategory = null;
                          });
                          _applyFilters();
                        },
                      ),
                      const SizedBox(width: 8),
                      ...AgeCategory.values.map((category) {
                        return Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: _buildFilterChip(
                            label: category.displayName,
                            isSelected: _selectedAgeCategory == category,
                            onSelected: (selected) {
                              setState(() {
                                _selectedAgeCategory = selected ? category : null;
                              });
                              _applyFilters();
                            },
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ],
            ),
          ),
          
          // Scenarios List
          Expanded(
            child: BlocBuilder<ScenarioBloc, ScenarioState>(
              builder: (context, scenarioState) {
                if (scenarioState is ScenarioLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                
                if (scenarioState is ScenarioLoaded) {
                  if (scenarioState.scenarios.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.search_off,
                            size: 64,
                            color: AppTheme.textSecondary,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            'Tidak ada skenario ditemukan',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Coba gunakan kata kunci lain',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    );
                  }
                  
                  return BlocBuilder<FavoritesBloc, FavoritesState>(
                    builder: (context, favoritesState) {
                      return ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: scenarioState.scenarios.length,
                        itemBuilder: (context, index) {
                          final scenario = scenarioState.scenarios[index];
                          final isFavorite = favoritesState is FavoritesLoaded
                              ? favoritesState.isFavorite(scenario.id)
                              : false;
                          
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: ScenarioCard(
                              scenario: scenario,
                              isFavorite: isFavorite,
                              onTap: () => context.push('/scenario-detail/${scenario.id}'),
                              onFavoriteToggle: () {
                                context.read<FavoritesBloc>().add(
                                  ToggleFavorite(scenarioId: scenario.id),
                                );
                              },
                            ),
                          );
                        },
                      );
                    },
                  );
                }
                
                if (scenarioState is ScenarioError) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Terjadi kesalahan',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        ElevatedButton(
                          onPressed: () {
                            context.read<ScenarioBloc>().add(const LoadAllScenarios());
                          },
                          child: const Text('Coba Lagi'),
                        ),
                      ],
                    ),
                  );
                }
                
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required bool isSelected,
    required Function(bool) onSelected,
  }) {
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: onSelected,
      selectedColor: AppTheme.lightGreen,
      backgroundColor: Colors.grey[200],
      checkmarkColor: AppTheme.primaryGreen,
      labelStyle: TextStyle(
        color: isSelected ? AppTheme.primaryGreen : AppTheme.textSecondary,
        fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
      ),
    );
  }

  void _applyFilters() {
    context.read<ScenarioBloc>().add(
      FilterScenarios(
        ageCategory: _selectedAgeCategory,
        emotionalIntensity: _selectedIntensity,
      ),
    );
  }
}