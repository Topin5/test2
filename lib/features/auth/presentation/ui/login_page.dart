import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test2/core/base/base_state.dart';
import 'package:test2/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:test2/features/auth/presentation/bloc/auth_event.dart';
import 'package:test2/features/tasks/presentation/ui/tasks_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
 final _formKey = GlobalKey<FormState>();
 final _emailController = TextEditingController(text: 'student@gmai.com');
 final _passwordController = TextEditingController(text: '8888888');
 bool _obscurePassword = true;

  @override 
  void dispose(){
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed(){
    if(_formKey.currentState!.validate()){
      context.read<AuthBloc>().add(
        LoginAuthEvent(
          email: _emailController.text.trim(), 
          password: _passwordController.text),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child:  Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.check_circle_outline, size: 60),
                SizedBox(height: 15),
                Text('TasksHub', textAlign: TextAlign.center, style:  Theme.of(context).textTheme.headlineMedium),
                SizedBox(height: 7),
                Text('войдите чтобы продолжить', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium),
                SizedBox(height: 30),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    labelText: 'email',
                    prefixIcon: Icon(Icons.email),
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if(value == null || value.trim().isEmpty){
                      return 'ведите email';
                    }return null;
                  },
                ),
                SizedBox(height: 15),
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'пароль',
                    prefixIcon: Icon(Icons.password),
                    border: OutlineInputBorder(),
                    suffixIcon: IconButton(
                      onPressed: (){
                        setState(() => _obscurePassword = !_obscurePassword                         
                        );
                      }, icon: Icon(
                        _obscurePassword
                            ? Icons.visibility
                            : Icons.visibility_off
                      )),
                  ),
                  validator: (value){
                    if(value == null || value.isEmpty){
                      return 'введите пароль';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 25),
                BlocConsumer<AuthBloc, BaseState<dynamic>>(
                  listener: (context, state){
                    if(state is LoadedState){
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(builder: (_)=> TasksListPage()),
                      );
                    }else if (state is ErrorState){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(state.failure.message),
                        backgroundColor: Colors.red,)
                      );
                    }
                  },
                  builder: (context, state) {
                    final isLoading = state is LoadingState;
                    return ElevatedButton(onPressed: isLoading ? null : _onLoginPressed, 
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 15),
                    ),
                    child: isLoading
                          ? SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                          : Text('войти')
                          );
                  },
                )
              ],
            )),
        ),
      )),
    );
  }
}