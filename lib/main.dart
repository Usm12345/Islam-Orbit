import 'package:flutter/material.dart';
import 'screens/splash_screenandpages.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

/*
const FirebaseOptions firebaseOptions = FirebaseOptions(
  apiKey: "AIza...",
  authDomain: "your-project.firebaseapp.com",
  projectId: "your-project",
  storageBucket: "your-project.appspot.com",
  messagingSenderId: "123456789",
  appId: "1:123456789:web:abc123",
);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(options: firebaseOptions);
  } else {
    await Firebase.initializeApp(); // Mobile loads config from firebase_options.dart
  }

  runApp(MyApp());
}
*/

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyD2GaF581MyG5MdwHW8QTZ2kXQNDmiyJyw",
      appId: "1:864551565059:android:6763a0c0d236862da75b36",
      messagingSenderId: "864551565059",
      projectId: "islam-orbit",
      storageBucket: "islam-orbit.firebasestorage.app",
    ),
  );
  runApp(const MyApp());
}



/*
void main() {
  runApp(const MyApp());
}
*/

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Islam Orbit',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        useMaterial3: true,
      ),
      home:  SplashScreen(),
    );
  }
}


