import 'dart:developer';

import 'package:claimit_app/features/dashboard/models/giveaway_model.dart';
import 'package:claimit_app/features/dashboard/repository/giveaway_repository.dart';
import 'package:claimit_app/features/dashboard/repository/supabase_repository.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:url_launcher/url_launcher.dart';

class DashboardViewModel extends ChangeNotifier {
  final SupabaseFavourite repo = SupabaseFavourite();
  GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  int selectedIndex = 0;
  bool liked = false;
  List<GiveawayModel> favourites = [];
  List<GiveawayModel> itemlist = [];

  void init() async {
    selectedIndex = 0;
    await productApiCall();
    notifyListeners();
  }

  void changeTab(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  Future<void> loadFavorites() async {
    favourites = await repo.getFavorites();
    notifyListeners();
  }

  Future<void> addFavourite(GiveawayModel game) async {
    await repo.addFavourite(game: game);

    await loadFavorites();

    notifyListeners();
  }

  void likedPress() {
    liked = !liked;
    notifyListeners();
  }

  productApiCall() async {
    final value = await GiveawayAPI.getData();
    if (value.rescode! >= 200 && value.rescode! <= 210) {
      log('200 Success productApiCall');
      itemlist = value.data!;
      notifyListeners();
    } else if (value.rescode! >= 400 && value.rescode! <= 410) {
      log('400 error productApiCall');
      Get.snackbar(
        '400 Error',
        'SomeThing Went Wrong',
        colorText: Colors.white,
        backgroundColor: Colors.redAccent,
        duration: Duration(seconds: 3),
      );
    } else {
      log('500 error productApiCall');
      Get.snackbar(
        '500 Error',
        'Network Error - Unreachable',
        colorText: Colors.white,
        backgroundColor: Colors.redAccent,
        duration: Duration(seconds: 3),
      );
    }
  }

  Future<void> openLink(String url) async {
    final uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }
}
