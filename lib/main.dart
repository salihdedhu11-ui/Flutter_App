import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:social_media_clone/views/signup_screen.dart';
import 'constants.dart';
import 'services/hive_service.dart';
import 'controllers/auth_controller.dart';
import 'controllers/post_controller.dart';
import 'views/splash_screen.dart';
import 'views/login_screen.dart';
import 'views/feed_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await HiveService.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => AuthController()..restoreSession(),
        ),
        ChangeNotifierProvider(create: (_) => PostController()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppText.appName,
        theme: ThemeData(
          primaryColor: AppColors.primary,
          scaffoldBackgroundColor: AppColors.background,
          appBarTheme: const AppBarTheme(
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.transparent,
            foregroundColor: AppColors.text,
          ),
        ),
        initialRoute: '/',
        routes: {
          '/': (_) => const SplashScreen(),
          '/login': (_) => const LoginScreen(),
          '/signup': (_) => const SignupScreen(),
          '/feed': (_) => const FeedScreen(),
        },
      ),
    );
  }
}
