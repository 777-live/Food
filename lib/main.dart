import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:food/cubit/sign_up_cubit.dart';
import 'package:food/screens/login_screen.dart';
import 'package:food/screens/sign_up_screen.dart';
import 'package:food/screens/splash_screen.dart';
import 'package:get_storage/get_storage.dart';

void main() async {
  await GetStorage.init();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => AuthCubit()),
       
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Food go",
      theme: ThemeData(
        colorScheme: ColorScheme.light()
      ),
      home: SplashScreen(),
    );
  }
}