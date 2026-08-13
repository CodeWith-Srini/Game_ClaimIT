import 'package:claimit_app/features/dashboard/models/giveaway_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseFavourite {
  final supabase = Supabase.instance.client;

  Future<bool> addFavourite({required GiveawayModel game}) async {
    final exists = await isFavourite(game.id);

    if (exists) {
      return true;
    }

    final userId = supabase.auth.currentUser!.id;

    await supabase.from('UserFavorites').insert({
      'user_id': userId,
      'game_id': game.id,
      'title': game.title,
      'worth': game.worth,
      'thumbnail': game.thumbnail,
      'image': game.image,
      'description': game.description,
      'instructions': game.instructions,
      'open_giveaway_url': game.openGiveawayUrl,
      'published_date': game.publishedDate,
      'type': game.type,
      'platforms': game.platforms,
      'end_date': game.endDate,
      'users': game.users,
      'status': game.status,
      'gamerpower_url': game.gamerpowerUrl,
    });

    return true;
  }

  Future<void> removeFavourite(int gameId) async {
    final userId = supabase.auth.currentUser!.id;

    await supabase
        .from('UserFavorites')
        .delete()
        .eq('user_id', userId)
        .eq('game_id', gameId);
  }

  Future<bool> isFavourite(int gameId) async {
    final userId = supabase.auth.currentUser!.id;

    final result = await supabase
        .from('UserFavorites')
        .select()
        .eq('user_id', userId)
        .eq('game_id', gameId);

    return result.isNotEmpty;
  }

  Future<List<GiveawayModel>> getFavorites() async {
    final userId = supabase.auth.currentUser!.id;

    final result = await supabase
        .from('UserFavorites')
        .select()
        .eq('user_id', userId);

    return result.map((e) => GiveawayModel.fromJson(e)).toList();
  }
}
