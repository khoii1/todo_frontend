import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import '../data/datasources/api_client.dart';
import '../data/datasources/auth_remote_datasource.dart';
import '../data/datasources/todo_remote_datasource.dart';
import '../data/datasources/tag_remote_datasource.dart';
import '../data/datasources/expense_category_remote_datasource.dart';
import '../data/datasources/transaction_remote_datasource.dart';
import '../data/datasources/budget_remote_datasource.dart';
import '../data/datasources/reminder_remote_datasource.dart';
import '../data/datasources/event_remote_datasource.dart';
import '../data/datasources/weather_remote_datasource.dart';
import '../data/datasources/local/database_helper.dart';
import '../data/datasources/local/todo_local_datasource.dart';
import '../data/datasources/local/transaction_local_datasource.dart';
import '../data/datasources/local/budget_local_datasource.dart';
import '../data/datasources/local/event_local_datasource.dart';
import '../data/repositories/auth_repository_impl.dart';
import '../data/repositories/todo_repository_impl.dart';
import '../data/repositories/tag_repository_impl.dart';
import '../data/repositories/expense_category_repository_impl.dart';
import '../data/repositories/transaction_repository_impl.dart';
import '../data/repositories/budget_repository_impl.dart';
import '../data/repositories/reminder_repository_impl.dart';
import '../data/repositories/event_repository_impl.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/todo_repository.dart';
import '../domain/repositories/tag_repository.dart';
import '../domain/repositories/expense_category_repository.dart';
import '../domain/repositories/transaction_repository.dart';
import '../domain/repositories/budget_repository.dart';
import '../domain/repositories/reminder_repository.dart';
import '../domain/repositories/event_repository.dart';

final getIt = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async {
  // Database
  getIt.registerLazySingleton<DatabaseHelper>(() => DatabaseHelper());

  // API Client
  getIt.registerLazySingleton<ApiClient>(() => ApiClient());

  // Data Sources
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<TodoRemoteDataSource>(
    () => TodoRemoteDataSource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<TagRemoteDataSource>(
    () => TagRemoteDataSource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<ExpenseCategoryRemoteDataSource>(
    () => ExpenseCategoryRemoteDataSource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<TransactionRemoteDataSource>(
    () => TransactionRemoteDataSource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<BudgetRemoteDataSource>(
    () => BudgetRemoteDataSource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<ReminderRemoteDataSource>(
    () => ReminderRemoteDataSource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<EventRemoteDataSource>(
    () => EventRemoteDataSource(getIt<ApiClient>()),
  );
  getIt.registerLazySingleton<WeatherRemoteDataSource>(
    () => WeatherRemoteDataSource(getIt<ApiClient>()),
  );

  // Local Data Sources
  getIt.registerLazySingleton<TodoLocalDataSource>(
    () => TodoLocalDataSource(getIt<DatabaseHelper>()),
  );
  getIt.registerLazySingleton<TransactionLocalDataSource>(
    () => TransactionLocalDataSource(getIt<DatabaseHelper>()),
  );
  getIt.registerLazySingleton<BudgetLocalDataSource>(
    () => BudgetLocalDataSource(getIt<DatabaseHelper>()),
  );
  getIt.registerLazySingleton<EventLocalDataSource>(
    () => EventLocalDataSource(getIt<DatabaseHelper>()),
  );

  // Repositories
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt<AuthRemoteDataSource>()),
  );
  getIt.registerLazySingleton<TodoRepository>(
    () => TodoRepositoryImpl(
      getIt<TodoRemoteDataSource>(),
      getIt<TodoLocalDataSource>(),
    ),
  );
  getIt.registerLazySingleton<TagRepository>(
    () => TagRepositoryImpl(getIt<TagRemoteDataSource>()),
  );
  getIt.registerLazySingleton<ExpenseCategoryRepository>(
    () =>
        ExpenseCategoryRepositoryImpl(getIt<ExpenseCategoryRemoteDataSource>()),
  );
  getIt.registerLazySingleton<TransactionRepository>(
    () => TransactionRepositoryImpl(
      getIt<TransactionRemoteDataSource>(),
      getIt<TransactionLocalDataSource>(),
    ),
  );
  getIt.registerLazySingleton<BudgetRepository>(
    () => BudgetRepositoryImpl(
      getIt<BudgetRemoteDataSource>(),
      getIt<BudgetLocalDataSource>(),
    ),
  );
  getIt.registerLazySingleton<ReminderRepository>(
    () => ReminderRepositoryImpl(getIt<ReminderRemoteDataSource>()),
  );
  getIt.registerLazySingleton<EventRepository>(
    () => EventRepositoryImpl(
      getIt<EventRemoteDataSource>(),
      getIt<EventLocalDataSource>(),
    ),
  );
}
