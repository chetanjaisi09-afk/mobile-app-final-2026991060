import 'package:flutter/material.dart';
import '../models/meal.dart';
import '../services/api_service.dart';
import '../services/favorites_service.dart';
import '../widgets/error_view.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late Future<List<MealDetail>> _future;

  @override
  void initState() {
    super.initState();
    _future = _loadFavorites();
  }

  // Read saved ids, then fetch each meal from the API.
  Future<List<MealDetail>> _loadFavorites() async {
    final ids = await FavoritesService.getIds();
    return Future.wait(ids.map((id) => ApiService.getMealDetail(id)));
  }

  void _reload() {
    setState(() {
      _future = _loadFavorites();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: FutureBuilder<List<MealDetail>>(
        future: _future,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return ErrorView(
              message: 'Could not load favorites.\nCheck your internet connection.',
              onRetry: _reload,
            );
          }
          final meals = snapshot.data!;
          if (meals.isEmpty) {
            return const Center(child: Text('No favorites yet.'));
          }
          return ListView.builder(
            itemCount: meals.length,
            itemBuilder: (context, index) {
              final meal = meals[index];
              return ListTile(
                leading: Image.network(
                  meal.image,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
                ),
                title: Text(meal.name),
                subtitle: Text('${meal.category} • ${meal.area}'),
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => MealDetailScreen(mealId: meal.id),
                    ),
                  );
                  // User may have removed it from favorites, so refresh.
                  _reload();
                },
              );
            },
          );
        },
      ),
    );
  }
}
