import 'package:flutter/material.dart';
import 'package:masakin/app_colors.dart';
import 'package:masakin/model/meal_model.dart';
import 'package:masakin/service/api_service.dart';
import 'package:masakin/widget/loading_widget.dart';
import 'package:masakin/widget/meal_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _apiService = ApiService();
  late Future<List<MealSummary>> _mealsFuture;
  final _categories = ['Chicken', 'Seafood', 'Beef', 'Dessert'];
  String _selectedCategory = 'Chicken';

  @override
  void initState() {
    super.initState();
    _mealsFuture = _apiService.fetchMeals(category: _selectedCategory);
  }

  void _changeCategory(String category) {
    setState(() {
      _selectedCategory = category;
      _mealsFuture = _apiService.fetchMeals(category: category);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Mau masak apa?',
                style: TextStyle(
                  color: AppColors.ink,
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 42,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _categories.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final category = _categories[index];
                    final selected = category == _selectedCategory;
                    return ChoiceChip(
                      selected: selected,
                      label: Text(category),
                      avatar: Icon(
                        _categoryIcon(category),
                        size: 18,
                        color: selected ? AppColors.ink : AppColors.warmOrange,
                      ),
                      selectedColor: AppColors.primaryYellow,
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: selected
                            ? AppColors.primaryYellow
                            : AppColors.softGrey.withValues(alpha: 0.55),
                      ),
                      onSelected: (_) => _changeCategory(category),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: FutureBuilder<List<MealSummary>>(
            future: _mealsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const LoadingWidget();
              }
              if (snapshot.hasError) {
                return EmptyStateWidget(
                  icon: Icons.wifi_off_rounded,
                  title: 'Belum bisa ambil resep',
                  message: 'Cek koneksi internet lalu coba lagi.',
                  action: TextButton.icon(
                    onPressed: () => _changeCategory(_selectedCategory),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Coba lagi'),
                  ),
                );
              }

              final meals = snapshot.data ?? [];
              return GridView.builder(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 0.74,
                ),
                itemCount: meals.length,
                itemBuilder: (context, index) => MealCard(meal: meals[index]),
              );
            },
          ),
        ),
      ],
    );
  }
}

IconData _categoryIcon(String category) {
  return switch (category) {
    'Seafood' => Icons.set_meal_outlined,
    'Beef' => Icons.lunch_dining_outlined,
    'Dessert' => Icons.cake_outlined,
    _ => Icons.soup_kitchen_outlined,
  };
}
