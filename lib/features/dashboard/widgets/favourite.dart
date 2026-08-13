import 'package:claimit_app/core/extensions/screenextension.dart';
import 'package:claimit_app/features/dashboard/view/game_details.dart';
import 'package:claimit_app/features/dashboard/viewmodel/dashboard_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Consumer<DashboardViewModel>(
      builder: (context, controller, child) {
        final items = controller.favourites;

        if (items.isEmpty) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.favorite_border, size: 64, color: Colors.white24),
                SizedBox(height: 16),
                Text(
                  'No saved giveaways yet',
                  style: TextStyle(color: Colors.white54, fontSize: 16),
                ),
                SizedBox(height: 8),
                Text(
                  'Tap ♥ on any game to save it here',
                  style: TextStyle(color: Colors.white38, fontSize: 13),
                ),
              ],
            ),
          );
        }

        return Container(
          padding: EdgeInsets.only(
            left: context.screenwidth * 0.03,
            right: context.screenwidth * 0.03,
          ),
          child: SizedBox(
            height: context.screenheight,
            child: GridView.builder(
              physics: BouncingScrollPhysics(),
              itemCount: items.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: context.screenheight * 0.03,
                crossAxisSpacing: context.screenwidth * 0.02,
                childAspectRatio: 1.1,
              ),

              itemBuilder: (context, index) {
                final lists = items[index];
                return InkWell(
                  onTap: () {
                    Get.to(
                      () => ItemDetailsPage(gameData: lists),
                      transition: Transition.cupertino,
                      duration: Duration(seconds: 2),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: SizedBox(
                            height: context.screenheight * 0.13,
                            child: Image.network(
                              lists.thumbnail,
                              fit: BoxFit.cover,
                              loadingBuilder: (
                                context,
                                child,
                                loadingProgress,
                              ) {
                                if (loadingProgress == null) return child;

                                return Shimmer.fromColors(
                                  baseColor: Colors.grey.shade300,
                                  highlightColor: Colors.grey.shade100,
                                  child: Container(color: Colors.white),
                                );
                              },
                            ),
                          ),
                        ),
                        SizedBox(height: context.screenheight * 0.01),
                        SizedBox(
                          width: context.screenwidth * 0.5,
                          child: Text(
                            lists.title,
                            style: theme.textTheme.bodyMedium!.copyWith(
                              fontFamily: GoogleFonts.exo2().fontFamily,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              letterSpacing: 0.8,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}
