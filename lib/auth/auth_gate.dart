import 'package:flutter/material.dart';
import '../main.dart';
import 'login_page.dart';
import '../pages/home_page.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: supabase.auth.onAuthStateChange,
      builder: (context, snapshot) {
        
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        
        final session = snapshot.hasData ? snapshot.data!.session : null;

        if (session != null) {
          
          return const HomePage();
        } else {
          
          return const LoginPage();
        }
      },
    );
  }
}

