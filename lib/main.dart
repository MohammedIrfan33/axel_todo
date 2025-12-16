import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/core/routs/app_router.dart';
import 'package:todo/featurs/auth/presentation/bloc/auth_bloc.dart';
import 'package:todo/featurs/home/presentation/bloc/todo_bloc.dart';
import 'core/di/service_locator.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await di.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthBloc>(
          create: (_) => di.sl<AuthBloc>(),
        ),
         BlocProvider<TodoBloc>(
          create: (_) => di.sl<TodoBloc>(),
        ),
      ],
      child: MaterialApp.router(
        debugShowCheckedModeBanner: false,
        title: 'Todo App',
        theme: ThemeData(primarySwatch: Colors.teal),
        routerConfig: AppRouter.router,
      ),
    );
  }
}
