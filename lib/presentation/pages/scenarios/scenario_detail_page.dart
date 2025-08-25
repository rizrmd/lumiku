import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../../data/models/scenario.dart';
import '../../bloc/scenario/scenario_bloc.dart';
import '../../bloc/favorites/favorites_bloc.dart';

class ScenarioDetailPage extends StatefulWidget {
  final String scenarioId;

  const ScenarioDetailPage({
    super.key,
    required this.scenarioId,
  });

  @override
  State<ScenarioDetailPage> createState() => _ScenarioDetailPageState();
}

class _ScenarioDetailPageState extends State<ScenarioDetailPage> {
  @override
  void initState() {
    super.initState();
    // Load scenarios if not already loaded
    final state = context.read<ScenarioBloc>().state;
    if (state is! ScenarioLoaded) {
      context.read<ScenarioBloc>().add(const LoadAllScenarios());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: BlocBuilder<ScenarioBloc, ScenarioState>(
        builder: (context, state) {
          if (state is ScenarioLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is ScenarioLoaded) {
            final scenario = state.scenarios.firstWhere(
              (s) => s.id == widget.scenarioId,
              orElse: () => _getMockScenario(),
            );

            return CustomScrollView(
              slivers: [
                // App Bar
                SliverAppBar(
                  expandedHeight: 200,
                  pinned: true,
                  backgroundColor: Colors.white,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back, color: AppTheme.textPrimary),
                    onPressed: () {
                      if (Navigator.of(context).canPop()) {
                        Navigator.of(context).pop();
                      } else {
                        context.go('/scenarios');
                      }
                    },
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppTheme.primaryGreen.withOpacity(0.8),
                            AppTheme.lightGreen,
                          ],
                        ),
                      ),
                      child: Center(
                        child: Icon(
                          Icons.psychology,
                          size: 80,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                    ),
                  ),
                  actions: [
                    BlocBuilder<FavoritesBloc, FavoritesState>(
                      builder: (context, favoritesState) {
                        final isFavorite = favoritesState is FavoritesLoaded
                            ? favoritesState.isFavorite(scenario.id)
                            : false;
                        
                        return IconButton(
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? Colors.red : AppTheme.textPrimary,
                          ),
                          onPressed: () {
                            context.read<FavoritesBloc>().add(
                              ToggleFavorite(scenarioId: scenario.id),
                            );
                          },
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.share, color: AppTheme.textPrimary),
                      onPressed: () {
                        // TODO: Implement share
                      },
                    ),
                  ],
                ),

                // Content
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        Text(
                          scenario.title,
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        
                        const SizedBox(height: 12),
                        
                        // Tags
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _buildTag(
                              context,
                              scenario.ageCategory.displayName,
                              _getColorFromHex(scenario.ageCategory.colorHex),
                            ),
                            _buildTag(
                              context,
                              scenario.emotionalIntensity.displayName,
                              _getColorFromHex(scenario.emotionalIntensity.colorHex),
                            ),
                            ...scenario.tags.map((tag) => _buildTag(
                              context,
                              tag,
                              AppTheme.lightGreen,
                            )),
                          ],
                        ),
                        
                        const SizedBox(height: 24),
                        
                        // Quick Analysis Section
                        _buildSection(
                          context,
                          title: 'ANALISIS CEPAT',
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Kenapa Ini Terjadi?',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                scenario.description,
                                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  height: 1.5,
                                  color: AppTheme.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Main Goal Section
                        _buildSection(
                          context,
                          title: 'Tujuan Utama Anda',
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: AppTheme.lightGreen.withOpacity(0.3),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              scenario.quickSolution,
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppTheme.primaryGreen,
                              ),
                            ),
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // What to Avoid Section
                        _buildSection(
                          context,
                          title: 'Hindari Jebakan Ini 🚫',
                          child: Column(
                            children: scenario.avoidActions.map((action) => 
                              Padding(
                                padding: const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text('• ', style: TextStyle(fontSize: 16)),
                                    Expanded(
                                      child: Text(
                                        action,
                                        style: Theme.of(context).textTheme.bodyLarge,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ).toList(),
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Script/Steps Section
                        _buildSection(
                          context,
                          title: 'Skrip Ajaib 💡',
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Langkah-langkah:',
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 12),
                              ...scenario.detailedSteps.asMap().entries.map((entry) => 
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 12),
                                  child: Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        width: 24,
                                        height: 24,
                                        decoration: BoxDecoration(
                                          color: AppTheme.primaryGreen,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Center(
                                          child: Text(
                                            '${entry.key + 1}',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          entry.value,
                                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                            height: 1.5,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ],
            );
          }

          return const Center(
            child: Text('Scenario not found'),
          );
        },
      ),
    );
  }

  Widget _buildSection(BuildContext context, {
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: AppTheme.textSecondary,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildTag(BuildContext context, String label, Color backgroundColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          fontWeight: FontWeight.w500,
          color: _getTextColorForBackground(backgroundColor),
        ),
      ),
    );
  }

  Color _getColorFromHex(String hexColor) {
    final hex = hexColor.replaceAll('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  Color _getTextColorForBackground(Color backgroundColor) {
    final luminance = backgroundColor.computeLuminance();
    return luminance > 0.5 ? AppTheme.textPrimary : AppTheme.textPrimary.withOpacity(0.8);
  }

  Scenario _getMockScenario() {
    return Scenario(
      id: widget.scenarioId,
      title: 'Skenario tidak ditemukan',
      description: 'Skenario yang Anda cari tidak tersedia.',
      content: '',
      tags: [],
      ageCategory: AgeCategory.oneToTwo,
      emotionalIntensity: EmotionalIntensity.low,
      quickSolution: '',
      detailedSteps: [],
      avoidActions: [],
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
    );
  }
}