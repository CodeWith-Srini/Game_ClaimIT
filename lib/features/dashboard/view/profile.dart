import 'package:claimit_app/core/constants/app_constants.dart';

import 'package:claimit_app/core/extensions/screenextension.dart';
import 'package:claimit_app/core/routes/route_names.dart';
import 'package:claimit_app/core/widgets/app_alert.dart';
import 'package:claimit_app/features/auth/viewmodel/auth_viewmodel.dart';
import 'package:claimit_app/features/dashboard/viewmodel/dashboard_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: context.screenwidth * 0.04),
          child: Column(
            children: [
              SizedBox(height: context.screenheight * 0.03),
              Row(
                children: [
                  Image.asset('Assets/profile.png', scale: 1.5),
                  SizedBox(width: context.screenwidth * 0.02),
                  SizedBox(
                    width: context.screenwidth * 0.7,
                    child: Text(
                      ConstantValues.usermail!,
                      style: theme.textTheme.bodyMedium!.copyWith(
                        color: Colors.white,
                        fontFamily: GoogleFonts.exo2().fontFamily,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.screenheight * 0.03),
              InkWell(
                onTap: () {
                  context.read<DashboardViewModel>().openLink(
                    "https://github.com/srinibuson/GameClaimApp/releases",
                  );
                },
                child: Row(
                  children: [
                    Image.asset('Assets/git.png', scale: 1.5),
                    SizedBox(width: context.screenwidth * 0.02),
                    SizedBox(
                      width: context.screenwidth * 0.7,
                      child: Text(
                        'View In GitHub',
                        style: theme.textTheme.bodyMedium!.copyWith(
                          color: Colors.white,
                          fontFamily: GoogleFonts.exo2().fontFamily,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: context.screenheight * 0.03),
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      'Assets/cup2.png',
                      color: Colors.white,
                      scale: 1.5,
                    ),
                  ),
                  SizedBox(width: context.screenwidth * 0.02),
                  SizedBox(
                    width: context.screenwidth * 0.7,

                    child: Text(
                      'Buy Me A Coffee',
                      style: theme.textTheme.bodyMedium!.copyWith(
                        color: Colors.white,
                        fontFamily: GoogleFonts.exo2().fontFamily,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: context.screenheight * 0.03),
              InkWell(
                onTap: () async {
                  final authViewModel = context.read<AuthViewModel>();
                  final shouldLogout = await AppAlert.confirmLogout(context);

                  if (shouldLogout == true) {
                    await authViewModel.logout();

                    Get.offAllNamed(RouteNames.loginpage);
                  }
                },
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        'Assets/logout.png',
                        color: Colors.white,
                        scale: 1.5,
                      ),
                    ),
                    SizedBox(width: context.screenwidth * 0.02),
                    SizedBox(
                      width: context.screenwidth * 0.7,

                      child: Text(
                        'Log Out',
                        style: theme.textTheme.bodyMedium!.copyWith(
                          color: Colors.redAccent,
                          fontFamily: GoogleFonts.exo2().fontFamily,
                          letterSpacing: 1,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
