import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';
import '../widgets/error_view.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({super.key, required this.mealId});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  late Future<MealDetail> _future;
  bool _isFav = false;

  @override
  void initState() {
    super.initState();
    _future = ApiService.getMealDetail(widget.mealId);
    _loadFav();
  }

  Future<void> _loadFav() async {
    final fav = await FavoritesService.isFavorite(widget.mealId);
    if (!mounted) return;
    setState(() {
      _isFav = fav;
    });
  }

  Future<void> _toggleFav() async {
    await FavoritesService.toggle(widget.mealId);
    await _loadFav();
  }

  void _retry() {
    setState(() {
      _future = ApiService.getMealDetail(widget.mealId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meal Details'),
        actions: [
          IconButton(
            icon: Icon(
              _isFav ? Icons.favorite : Icons.favorite_border,
              color: _isFav ? Colors.red : null,
            ),
            onPressed: _toggleFav,
          ),
        ],
      ),
      body: FutureBuilder<MealDetail>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return ErrorView(
              message: 'Could not load this meal.\nCheck your internet connection.',
              onRetry: _retry,
            );
          }
          final meal = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Image.network(
                    meal.image,
                    height: 220,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.broken_image, size: 60),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  meal.name,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text('Category: ${meal.category}'),
                Text('Area: ${meal.area}'),
                const SizedBox(height: 16),
                const Text(
                  'Ingredients',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                for (final item in meal.ingredients) Text('• $item'),
                const SizedBox(height: 16),
                const Text(
                  'Instructions',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(meal.instructions),
              ],
            ),
          );
        },
      ),
    );
  }
}
