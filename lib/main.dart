import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: 'AIzaSyDceAEJlu8rzQlPoqZLDt9LZ1scb2ivaN0',
        authDomain: 'dev-gui-lin.firebaseapp.com',
        databaseURL: 'https://dev-gui-lin-default-rtdb.firebaseio.com',
        projectId: 'dev-gui-lin',
        storageBucket: 'dev-gui-lin.appspot.com',
        messagingSenderId: '811640932951',
        appId: '1:811640932951:web:de0facfd535e4746c67112',
        measurementId: 'G-DXJFMLF1QQ',
      ),
    );
  } else {
    await Firebase.initializeApp();
  }
  runApp(const GuiaLincolnApp());
}

class GuiaLincolnApp extends StatelessWidget {
  const GuiaLincolnApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lincoln Guía',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1565C0),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
