import 'package:claimit_app/core/extensions/screenextension.dart';
import 'package:claimit_app/features/auth/viewmodel/splash_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SplashViewModel>().init(context);
    });
  }

  bool pressed = false;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: RepaintBoundary(
              child: Lottie.asset(
                'Assets/loading.json',
                renderCache: RenderCache.raster,
                height: context.screenheight * 0.15,
              ),
            ),
          ),
          Text(
            'A GOOD GAMER NEVER MISSES FREE LOOT',
            style: theme.textTheme.bodyMedium!.copyWith(
              fontFamily: GoogleFonts.exo2().fontFamily,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
