import 'package:blood_bridge/config/data/cubit/blood_reques/bloodreques_cubit.dart';
import 'package:blood_bridge/config/data/cubit/getchat/chat_cubit.dart';
import 'package:blood_bridge/config/data/cubit/user_info/userinfo_cubit.dart';
import 'package:blood_bridge/config/firebase/notifcation.dart';
import 'package:blood_bridge/config/routes/app_routes.dart';
import 'package:blood_bridge/style/app_colors.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final navigatorKey = GlobalKey<NavigatorState>();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final regscreen = prefs.getBool("regscreen") ?? false;
  final token = prefs.getString('token');
  await prefs.setBool('is_fresh_launch', true);
  await Firebase.initializeApp();
  await FirebaseNotificationService().initialize();
  runApp(MyApp(
    regscreen: regscreen,
    token: token,
  ));
}

class MyApp extends StatelessWidget {
  final bool regscreen;
  final String? token;

  const MyApp({
    super.key,
    required this.regscreen,
    required this.token,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => UserinfoCubit(),
        ),
        BlocProvider(
          create: (context) => BloodRequestCubit(),
        ),
        BlocProvider(
          create: (context) => ChatCubit(),
        )
      ],
      child: MaterialApp(
          theme: ThemeData(
              textSelectionTheme: const TextSelectionThemeData(
                  cursorColor: AppColors.primary,
                  selectionColor: AppColors.secondary,
                  selectionHandleColor: AppColors.primary),
              fontFamily: "Inter",
              scaffoldBackgroundColor: AppColors.white,
              appBarTheme: const AppBarTheme(backgroundColor: AppColors.white)),
          color: Colors.white,
          debugShowCheckedModeBanner: false,
          navigatorKey: navigatorKey,
          initialRoute: token == null
              ? regscreen
                  ? AppRoutes.rescreen
                  : AppRoutes.onborading
              : AppRoutes.main,
          routes: AppRoutes.routes),
    );
  }
}
