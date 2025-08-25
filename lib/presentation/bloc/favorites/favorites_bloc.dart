import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/scenario.dart';

part 'favorites_event.dart';
part 'favorites_state.dart';

class FavoritesBloc extends Bloc<FavoritesEvent, FavoritesState> {
  final List<String> _favoriteIds = [];

  FavoritesBloc() : super(FavoritesInitial()) {
    on<LoadFavorites>(_onLoadFavorites);
    on<AddToFavorites>(_onAddToFavorites);
    on<RemoveFromFavorites>(_onRemoveFromFavorites);
    on<ToggleFavorite>(_onToggleFavorite);
  }

  Future<void> _onLoadFavorites(
    LoadFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    emit(FavoritesLoading());
    
    await Future.delayed(const Duration(milliseconds: 500));
    
    emit(FavoritesLoaded(favoriteIds: List.from(_favoriteIds)));
  }

  Future<void> _onAddToFavorites(
    AddToFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    _favoriteIds.add(event.scenarioId);
    emit(FavoritesLoaded(favoriteIds: List.from(_favoriteIds)));
  }

  Future<void> _onRemoveFromFavorites(
    RemoveFromFavorites event,
    Emitter<FavoritesState> emit,
  ) async {
    _favoriteIds.remove(event.scenarioId);
    emit(FavoritesLoaded(favoriteIds: List.from(_favoriteIds)));
  }

  Future<void> _onToggleFavorite(
    ToggleFavorite event,
    Emitter<FavoritesState> emit,
  ) async {
    if (_favoriteIds.contains(event.scenarioId)) {
      _favoriteIds.remove(event.scenarioId);
    } else {
      _favoriteIds.add(event.scenarioId);
    }
    emit(FavoritesLoaded(favoriteIds: List.from(_favoriteIds)));
  }
}