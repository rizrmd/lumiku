import 'package:get_it/get_it.dart';
import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/scenario/scenario_bloc.dart';
import '../../presentation/bloc/favorites/favorites_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(() => AuthBloc());
  sl.registerFactory(() => ScenarioBloc());
  sl.registerFactory(() => FavoritesBloc());
  
  // Repositories
  // TODO: Add repositories when implemented
  
  // Data sources
  // TODO: Add data sources when implemented
  
  // External
  // TODO: Add external dependencies like Dio, SharedPreferences, etc.
}