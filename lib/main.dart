import 'package:claimit_app/core/theme/app_theme.dart';
import 'package:claimit_app/core/theme/theme_provider.dart';
import 'package:claimit_app/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:claimit_app/features/auth/viewmodel/splash_viewmodel.dart';
import 'package:claimit_app/features/auth/repository/auth_repository.dart';
import 'package:claimit_app/features/dashboard/viewmodel/dashboard_viewmodel.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:claimit_app/core/routes/app_router.dart';
import 'package:claimit_app/features/auth/view/splash_screen.dart';
// import 'package:flutter/scheduler.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  // timeDilation = 5;
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await Supabase.initialize(
    url: 'https://fgvgmxcxksatgwrhzvdc.supabase.co',
    publishableKey: 'sb_publishable_NEWQh8g-5_9Hx_hJyLCwyQ_zcCBzjqZ',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SplashViewModel()),
        ChangeNotifierProvider(create: (_) => AuthViewModel(AuthRepository())),
        ChangeNotifierProvider(create: (_) => DashboardViewModel()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          return GetMaterialApp(
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeProvider.themeMode,
            builder: (context, child) {
              return MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  alwaysUse24HourFormat: false,
                  textScaler: const TextScaler.linear(0.95),
                ),
                child: child!,
              );
            },
            debugShowCheckedModeBanner: false,
            home: const SplashScreen(),
            getPages: Routes.allRoute,
          );
        },
      ),
    );
  }
}
//git fixes