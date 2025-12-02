import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb, kDebugMode;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'initializer/injection.dart';
import 'data/datasources/api_client.dart';
import 'data/datasources/local/database_helper.dart';
import 'app/bloc/auth/auth_bloc.dart';
import 'app/bloc/todo/todo_bloc.dart';
import 'app/bloc/tag/tag_bloc.dart';
import 'app/bloc/transaction/transaction_bloc.dart';
import 'app/bloc/budget/budget_bloc.dart';
import 'app/bloc/event/event_bloc.dart';
import 'app/bloc/expense_category/expense_category_bloc.dart';
import 'app/bloc/theme/theme_bloc.dart';
import 'app/bloc/theme/theme_event.dart';
import 'app/bloc/theme/theme_state.dart';
import 'app/pages/login_page.dart';
import 'app/pages/home_page.dart';
import 'shared/services/fcm_service.dart';
import 'shared/theme/app_theme.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (!Platform.isWindows) {
    await Firebase.initializeApp();
  }
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final bool isWindows = !kIsWeb && Platform.isWindows;
  
  if (!isWindows) {
    try {
      await Firebase.initializeApp();
      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
    } catch (e) {
      if (kDebugMode) {
        print('Error initializing Firebase: $e');
      }
    }
  }

  await configureDependencies();

  // Khởi tạo database ngay khi app start
  try {
    final dbHelper = getIt<DatabaseHelper>();
    await dbHelper.database; // Điều này sẽ tạo database file
  } catch (e) {
    if (kDebugMode) {
      print('Error initializing database: $e');
    }
    // Don't rethrow - app should still work without local database
  }

  if (!isWindows) {
    try {
      final apiClient = getIt<ApiClient>();
      await FCMService().initialize(apiClient: apiClient);
    } catch (e) {
      // FCM initialization skipped
    }
  }

  runApp(const MyApp());
}

class _AuthWrapper extends StatelessWidget {
  const _AuthWrapper();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        int selectedIndex;
        if (state is AuthLoading) {
          selectedIndex = 0;
        } else if (state is AuthAuthenticated) {
          selectedIndex = 1;
        } else {
          // AuthUnauthenticated, AuthError, AuthInitial
          selectedIndex = 2;
        }

        // Use IndexedStack to keep all widgets in tree and prevent Navigator reset
        // This ensures Navigator history is never empty
        return IndexedStack(
          index: selectedIndex,
          children: const [
            Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            ),
            HomePage(),
            LoginPage(),
          ],
        );
      },
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => ThemeBloc()..add(const LoadTheme()),
        ),
        BlocProvider(
          create: (context) => AuthBloc()..add(const GetProfileRequested()),
        ),
        BlocProvider(create: (context) => TodoBloc()),
        BlocProvider(create: (context) => TagBloc()),
        BlocProvider(create: (context) => TransactionBloc()),
        BlocProvider(create: (context) => BudgetBloc()),
        BlocProvider(create: (context) => EventBloc()),
        BlocProvider(create: (context) => ExpenseCategoryBloc()),
      ],
      child: BlocBuilder<ThemeBloc, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            navigatorKey: navigatorKey,
            title: 'Todo App',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeState.themeMode,
            home: const _AuthWrapper(),
          );
        },
      ),
    );
  }
}
