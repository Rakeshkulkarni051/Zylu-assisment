import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'core/app_theme.dart';
import 'views/Splash_screen.dart';
import 'views/employee_screen.dart';
import 'services/firestore_service.dart';
import 'repositories/employee_repository.dart';
import 'viewmodels/employee_viewmodel.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider<FirestoreService>(create: (_) => FirestoreService()),
        ProxyProvider<FirestoreService, EmployeeRepository>(
          update: (_, firestoreService, __) =>
              EmployeeRepository(firestoreService),
        ),
        ChangeNotifierProxyProvider<EmployeeRepository, EmployeeViewModel>(
          create: (context) => EmployeeViewModel(
            Provider.of<EmployeeRepository>(context, listen: false),
          ),
          update: (_, repository, previous) =>
              previous ?? EmployeeViewModel(repository),
        ),
      ],
      child: MaterialApp(
        title: 'Zylu HR',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        initialRoute: '/',
        routes: {
          '/': (context) => const SplashScreen(),
          '/employees': (context) => const EmployeeScreen(),
        },
      ),
    );
  }
}
