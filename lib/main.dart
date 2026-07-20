import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/core/di/injection.dart';
import 'package:test2/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:test2/features/auth/presentation/ui/splash_page.dart';

Future<void> main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await initDependencies();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthBloc>(
    create: (_)=> sl<AuthBloc>(),
    child: const MaterialApp(
      home: SplashPage(),
    )
    );
}
}
