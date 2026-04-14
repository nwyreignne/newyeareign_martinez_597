import 'package:flutter/material.dart';
import 'package:modelhandler/screen/login_screen.dart';
import 'package:modelhandler/screen/product_screen.dart';
import 'package:modelhandler/screen/student_screen.dart';
import 'package:modelhandler/screen/users_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(url: 'https://ngpoxzwqnohgpoirpugp.supabase.co',
  anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5ncG94endxbm9oZ3BvaXJwdWdwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4ODI2OTIsImV4cCI6MjA4NzQ1ODY5Mn0.szLs34PFREr-iWIxjFopEIpkydJvIgOUfPJl128JI_0');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}