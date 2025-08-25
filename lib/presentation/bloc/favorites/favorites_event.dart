part of 'favorites_bloc.dart';

abstract class FavoritesEvent extends Equatable {
  const FavoritesEvent();

  @override
  List<Object> get props => [];
}

class LoadFavorites extends FavoritesEvent {
  const LoadFavorites();
}

class AddToFavorites extends FavoritesEvent {
  final String scenarioId;

  const AddToFavorites({required this.scenarioId});

  @override
  List<Object> get props => [scenarioId];
}

class RemoveFromFavorites extends FavoritesEvent {
  final String scenarioId;

  const RemoveFromFavorites({required this.scenarioId});

  @override
  List<Object> get props => [scenarioId];
}

class ToggleFavorite extends FavoritesEvent {
  final String scenarioId;

  const ToggleFavorite({required this.scenarioId});

  @override
  List<Object> get props => [scenarioId];
}