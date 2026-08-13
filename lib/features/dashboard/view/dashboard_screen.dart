import 'package:claimit_app/core/extensions/screenextension.dart';
import 'package:claimit_app/features/dashboard/viewmodel/dashboard_viewmodel.dart';
import 'package:claimit_app/features/dashboard/widgets/favourite.dart';
import 'package:claimit_app/features/dashboard/view/game_page.dart';
import 'package:claimit_app/features/dashboard/view/profile.dart';
import 'package:flutter/material.dart';
import 'package:glass_kit/glass_kit.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DashboardViewModel>().init();
    });
  }

  final List<Widget> pages = [ItemsPage(), FavouritesScreen(), ProfilePage()];

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<DashboardViewModel>();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {},
      child: Scaffold(
        extendBody: true,
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            Positioned.fill(child: pages[controller.selectedIndex]),

            Positioned(
              bottom: 0,
              child: Container(
                width: context.screenwidth,
                padding: EdgeInsets.symmetric(
                  horizontal: context.screenwidth * 0.05,
                  vertical: context.screenheight * 0.01,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: GlassContainer.clearGlass(
                    height: context.screenheight * 0.06,
                    // width: 260,
                    borderRadius: BorderRadius.circular(10),
                    blur: 5,
                    color: Colors.white.withValues(alpha: 0.1),
                    borderWidth: 0.5,
                    elevation: 10,
                    // filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: context.screenwidth * 0.05,
                        vertical: context.screenheight * 0.015,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.white.withValues(alpha: 0.08),

                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.25),
                          width: 1.2,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 30,
                            offset: Offset(0, 12),
                            spreadRadius: -10,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          InkWell(
                            onTap: () {
                              controller.changeTab(0);
                            },
                            child: Image.asset(
                              'Assets/home.png',
                              color:
                                  controller.selectedIndex == 0
                                      ? Colors.blueAccent
                                      : Colors.white,
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              controller.changeTab(1);
                            },
                            child: Image.asset(
                              'Assets/favorite.png',
                              color:
                                  controller.selectedIndex == 1
                                      ? Colors.blueAccent
                                      : Colors.white,
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              controller.changeTab(2);
                            },
                            child: Image.asset(
                              // scale: 0.5,
                              'Assets/profile3.png',
                              color:
                                  controller.selectedIndex == 2
                                      ? Colors.blueAccent
                                      : Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),

        // body: controller.nav![controller.selectedindex],
      ),
    );
  }
}
