import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:notes_app_firebase/blocs/auth_bloc.dart';
import 'package:notes_app_firebase/blocs/notes_bloc.dart';
import 'package:notes_app_firebase/repositories/auth_repository.dart';
import 'package:notes_app_firebase/repositories/notes_repository.dart';
import 'package:notes_app_firebase/screens/login_screen.dart';
import 'firebase_options.dart'; // auto-generated after Firebase setup

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc(AuthRepository())),
        BlocProvider(create: (_) => NotesBloc(NotesRepository())),
      ],
      child: MaterialApp(
        title: 'Notes App',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
        home: LoginScreen(),
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
