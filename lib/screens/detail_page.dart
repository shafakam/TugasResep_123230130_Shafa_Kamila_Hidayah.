import 'package:flutter/material.dart';
import 'package:masakin/app_colors.dart';
import 'package:masakin/model/meal_model.dart';
import 'package:masakin/service/api_service.dart';
import 'package:masakin/storage/favorite_service.dart';
import 'package:masakin/widget/detail_widgets.dart';
import 'package:masakin/widget/loading_widget.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key, required this.mealId});

  final String mealId;

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final _apiService = ApiService();
  final _favoriteService = FavoriteService();
  late Future<MealDetail> _detailFuture;

  @override
  void initState() {
    super.initState();
    _detailFuture = _apiService.fetchMealDetail(widget.mealId);
  }

  bool get _isFavorite => _favoriteService.isFavorite(widget.mealId);

  Future<void> _toggleFavorite(MealDetail meal) async {
    await _favoriteService.toggleFavorite(meal);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<MealDetail>(
        future: _detailFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const LoadingWidget();
          }
          if (snapshot.hasError) {
            return EmptyStateWidget(
              icon: Icons.error_outline_rounded,
              title: 'Detail belum tersedia',
              message: 'Resep ini gagal dimuat dari API.',
              action: TextButton.icon(
                onPressed: () => setState(
                  () => _detailFuture = _apiService.fetchMealDetail(
                    widget.mealId,
                  ),
                ),
                icon: const Icon(Icons.refresh),
                label: const Text('Coba lagi'),
              ),
            );
          }

          final meal = snapshot.data!;
          return CustomScrollView(
            slivers: [
              SliverAppBar(
                expandedHeight: 310,
                pinned: true,
                backgroundColor: AppColors.cream,
                foregroundColor: AppColors.ink,
                flexibleSpace: FlexibleSpaceBar(
                  background: Hero(
                    tag: 'meal-${meal.id}',
                    child: Image.network(meal.thumbnail, fit: BoxFit.cover),
                  ),
                ),
                actions: [
                  IconButton.filledTonal(
                    tooltip: _isFavorite ? 'Hapus favorit' : 'Tambah favorit',
                    onPressed: () => _toggleFavorite(meal),
                    icon: Icon(
                      _isFavorite ? Icons.favorite : Icons.favorite_border,
                      color: _isFavorite ? AppColors.warmOrange : AppColors.ink,
                    ),
                  ),
                  const SizedBox(width: 10),
                ],
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        meal.name,
                        style: const TextStyle(
                          color: AppColors.ink,
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          InfoPill(
                            icon: Icons.local_offer_outlined,
                            label: meal.category,
                          ),
                          InfoPill(
                            icon: Icons.public_rounded,
                            label: meal.area,
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      FilledButton.icon(
                        onPressed: () => _toggleFavorite(meal),
                        style: FilledButton.styleFrom(
                          backgroundColor: _isFavorite
                              ? AppColors.ink
                              : AppColors.warmOrange,
                          foregroundColor: Colors.white,
                          minimumSize: const Size.fromHeight(54),
                        ),
                        icon: Icon(
                          _isFavorite ? Icons.favorite : Icons.favorite_border,
                        ),
                        label: Text(
                          _isFavorite
                              ? 'Hapus dari Favorit'
                              : 'Tambah ke Favorit',
                        ),
                      ),
                      const SizedBox(height: 28),
                      const SectionTitle('Bahan-bahan'),
                      const SizedBox(height: 12),
                      ...meal.ingredients.map(
                        (ingredient) => Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 8,
                                height: 8,
                                margin: const EdgeInsets.only(
                                  top: 7,
                                  right: 10,
                                ),
                                decoration: const BoxDecoration(
                                  color: AppColors.primaryYellow,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  ingredient,
                                  style: const TextStyle(
                                    color: AppColors.ink,
                                    fontSize: 15,
                                    height: 1.45,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      const SectionTitle('Instruksi memasak'),
                      const SizedBox(height: 12),
                      Text(
                        meal.instructions,
                        style: TextStyle(
                          color: AppColors.ink.withValues(alpha: 0.78),
                          fontSize: 15,
                          height: 1.62,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
