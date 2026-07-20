import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/core/base/base_state.dart';
import 'package:test2/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:test2/features/auth/presentation/bloc/auth_event.dart';
import 'package:test2/features/auth/presentation/ui/login_page.dart';
import 'package:test2/features/tasks/presentation/ui/tasks_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  
  @override
  void initState(){
    super.initState();
    context.read<AuthBloc>().add(const CheckAuthStatusEvent());
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocListener<AuthBloc, BaseState<dynamic>>(
        listener: (context, state) {
          if(state is LoadedState){
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_)=> const TasksListPage())
            );
          }else if(state is UnAuthState){
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (_)=> const LoginPage())
            );
          }
        },
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.check_circle, size: 60,),
              SizedBox(height: 20,),
              Text('TasksHub', style:  TextStyle(
                fontSize: 30, fontWeight: FontWeight.bold,
              ),),
              SizedBox(height: 25),
              CircularProgressIndicator(),
            ],
          ),
        ),
      )
    );
  }
}