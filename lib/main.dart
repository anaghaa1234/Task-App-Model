import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';

import 'package:task/model/todo_model.dart';
import 'package:task/utils/app_theme.dart';
import 'package:task/view model/auth_viewmodel.dart';
import 'package:task/view model/theme_viewmodel.dart';
import 'package:task/view model/todo_viewmodel.dart';
import 'package:task/view/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(TodoModelAdapter());
  await Hive.openBox<TodoModel>('todos');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthViewmodel>(
          create: (_) => AuthViewmodel(),
        ),
        ChangeNotifierProvider<TodoViewmodel>(
          create: (_) => TodoViewmodel(),
        ),
        ChangeNotifierProvider<ThemeViewmodel>(
          create: (_) => ThemeViewmodel(),
        ),
      ],

      child: Consumer<ThemeViewmodel>(
        builder: (context, themeVm, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Todo App',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeVm.themeMode,
            home: LoginScreen(),
          );
        },
      ),
    );
  }
}