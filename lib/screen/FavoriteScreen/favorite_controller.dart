import 'dart:convert';

import 'package:flutter_tablet_ui/model/favorite.dart';
import 'package:flutter_tablet_ui/model/favorites.dart';
import 'package:flutter_tablet_ui/services/apiservices.dart';
import 'package:flutter_tablet_ui/services/authentication_service.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteController extends GetxController {
  var isLoading = true.obs;

  RxString searchQuery = ''.obs;
  var groupedFavorites = <Favorites>[].obs;

  var favoritedEventIds = <int>{}.obs;

  var selectedCategory = "All Categories".obs;
  Future<void> fetchFavorites() async {
    try {
      isLoading.value = true;

      final pref = await SharedPreferences.getInstance();
      final userId = pref.getInt('id');
      final token = await AuthenticationService.getToken();

      final response = await http.get(
        Uri.parse('${Apiservices.getfavoriteEvent}?user_id=$userId'),
        headers: {"Authorization": "Bearer $token"},
      );

      if (response.statusCode == 200) {
        final List jsonResponse = jsonDecode(response.body);

        final Map<String, List<FavoriteEvent>> groupedMap = {};
        favoritedEventIds.clear();

        for (var item in jsonResponse) {
          if (item['favorite'] == null) continue;

          final date = item['created_at'].toString().split('T')[0];
          final favEvent = FavoriteEvent.fromJson(item['favorite'], item['id']);

          favoritedEventIds.add(favEvent.id);

          groupedMap.putIfAbsent(date, () => []).add(favEvent);
        }

        groupedFavorites.value = groupedMap.entries
            .where((e) => e.value.isNotEmpty)
            .map(
              (e) => Favorites(
                favoriteId: 0,
                date: e.key,
                favoriteEvents: e.value,
              ),
            )
            .toList();

        groupedFavorites.sort((a, b) => b.date.compareTo(a.date));
        groupedFavorites.refresh();
      } else {
        if (Get.isSnackbarOpen) {
          Get.closeAllSnackbars();
        }
        Get.snackbar('Server Error', '${response.statusCode}');
      }
    } catch (e) {
      if (Get.isSnackbarOpen) {
        Get.closeAllSnackbars();
      }
      Get.snackbar('Something went wrong', '$e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<bool> deleteFavorite(int favoriteId) async {
    final token = await AuthenticationService.getToken();
    try {
      final response = await http.get(
        Uri.parse('${Apiservices.delete}/$favoriteId'),
        headers: {"Authorization": "Bearer $token"},
      );

      final data = jsonDecode(response.body);

      if ((response.statusCode == 200) || data['status'] == true) {
        await fetchFavorites();
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  @override
  void onInit() {
    fetchFavorites();
    super.onInit();
  }
}
