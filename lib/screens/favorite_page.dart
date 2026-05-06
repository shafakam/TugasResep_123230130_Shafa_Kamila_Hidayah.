import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:masakin/app_colors.dart';
import 'package:masakin/storage/favorite_service.dart';
import 'package:masakin/widget/loading_widget.dart';
import 'package:masakin/widget/meal_card.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteService = FavoriteService();

    return ValueListenableBuilder(
      valueListenable: favoriteService.listenable(),
      builder: (context, Box box, _) {
        final meals = favoriteService.getFavorites();

        if (meals.isEmpty) {
          return const EmptyStateWidget(
            icon: Icons.favorite_border_rounded,
            title: 'Favorit masih kosong',
            message:
                'Tambahkan resep dari halaman detail untuk disimpan di sini.',
          );
        }

        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            childAspectRatio: 0.74,
          ),
          itemCount: meals.length,
          itemBuilder: (context, index) {
            final meal = meals[index];
            return MealCard(
              meal: meal,
              trailing: IconButton(
                tooltip: 'Hapus favorit',
                onPressed: () => favoriteService.removeFavorite(meal.id),
                icon: const Icon(
                  Icons.delete_outline_rounded,
                  color: AppColors.warmOrange,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
