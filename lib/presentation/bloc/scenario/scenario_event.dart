part of 'scenario_bloc.dart';

abstract class ScenarioEvent extends Equatable {
  const ScenarioEvent();

  @override
  List<Object?> get props => [];
}

class LoadRecommendedScenarios extends ScenarioEvent {
  const LoadRecommendedScenarios();
}

class LoadAllScenarios extends ScenarioEvent {
  const LoadAllScenarios();
}

class SearchScenarios extends ScenarioEvent {
  final String query;

  const SearchScenarios({required this.query});

  @override
  List<Object?> get props => [query];
}

class FilterScenarios extends ScenarioEvent {
  final AgeCategory? ageCategory;
  final EmotionalIntensity? emotionalIntensity;

  const FilterScenarios({
    this.ageCategory,
    this.emotionalIntensity,
  });

  @override
  List<Object?> get props => [ageCategory, emotionalIntensity];
}