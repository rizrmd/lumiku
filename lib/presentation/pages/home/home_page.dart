import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_theme.dart';
import '../../bloc/auth/auth_bloc.dart';
import '../../bloc/scenario/scenario_bloc.dart';
import '../../widgets/common/greeting_widget.dart';
import '../../widgets/common/scenario_card.dart';
import '../../widgets/common/search_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Load recommended scenarios
    context.read<ScenarioBloc>().add(const LoadRecommendedScenarios());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Greeting Section
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, authState) {
                  if (authState is AuthAuthenticated) {
                    return GreetingWidget(user: authState.user);
                  }
                  return const GreetingWidget();
                },
              ),
              
              const SizedBox(height: 24),
              
              // Search Bar
              CustomSearchBar(
                hintText: 'Cari ratusan skenario disini',
                onTap: () => context.go('/scenarios'),
                readOnly: true,
              ),
              
              const SizedBox(height: 24),
              
              // Welcome Message
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppTheme.lightGreen,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Selamat, Bunda makin jarang memakai tombol Bantuan. Bunda lebih tenang, suasana rumah makin kondusif.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppTheme.textPrimary,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Temukan berbagai skenario masalah dengan cepat di bawah',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Recommended Scenarios Section
              Text(
                'Skenario Rekomendasi',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: 16),
              
              // Scenarios List
              BlocBuilder<ScenarioBloc, ScenarioState>(
                builder: (context, state) {
                  if (state is ScenarioLoading) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  
                  if (state is ScenarioLoaded) {
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.scenarios.take(3).length,
                      separatorBuilder: (context, index) => const SizedBox(height: 12),
                      itemBuilder: (context, index) {
                        final scenario = state.scenarios[index];
                        return ScenarioCard(
                          scenario: scenario,
                          onTap: () => context.push('/scenario-detail/${scenario.id}'),
                        );
                      },
                    );
                  }
                  
                  if (state is ScenarioError) {
                    return Center(
                      child: Column(
                        children: [
                          Text(
                            'Gagal memuat skenario',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                          const SizedBox(height: 8),
                          ElevatedButton(
                            onPressed: () {
                              context.read<ScenarioBloc>().add(
                                const LoadRecommendedScenarios(),
                              );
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
              
              const SizedBox(height: 24),
              
              // View All Button
              Center(
                child: OutlinedButton(
                  onPressed: () => context.go('/scenarios'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppTheme.primaryGreen,
                    side: const BorderSide(color: AppTheme.primaryGreen),
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                  ),
                  child: const Text('Lihat Semua Skenario'),
                ),
              ),
              
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}