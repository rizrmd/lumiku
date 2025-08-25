part of 'scenario_bloc.dart';

abstract class ScenarioState extends Equatable {
  const ScenarioState();

  @override
  List<Object> get props => [];
}

class ScenarioInitial extends ScenarioState {}

class ScenarioLoading extends ScenarioState {}

class ScenarioLoaded extends ScenarioState {
  final List<Scenario> scenarios;

  const ScenarioLoaded({required this.scenarios});

  @override
  List<Object> get props => [scenarios];
}

class ScenarioError extends ScenarioState {
  final String message;

  const ScenarioError({required this.message});

  @override
  List<Object> get props => [message];
}