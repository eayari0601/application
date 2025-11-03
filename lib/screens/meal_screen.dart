import 'package:application/screens/meal_detail_screen.dart';
import 'package:flutter/material.dart';
import '../data/dummy_data_1.dart';
import '../models/meal.dart';

class MealScreen extends StatelessWidget {
  final String categoryId;
  final String categoryTitle;

  const MealScreen({
    super.key,
    required this.categoryId,
    required this.categoryTitle,
  });

  List<Meal> get categoryMeals {
    return dummyMeals.where((meal) {
      return meal.categories.contains(categoryId);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Meals for $categoryTitle'),
      ),
      body: categoryMeals.isEmpty
          ? Center(
              child: Text(
                'No meals found for this category!',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            )
          : ListView.builder(
              itemCount: categoryMeals.length,
              itemBuilder: (ctx, index) {
                final meal = categoryMeals[index];
            return InkWell(
  onTap: () {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => MealDetailScreen(meal: meal),
      ),
    );
  },
  child: Card(
    margin: const EdgeInsets.all(8),
    elevation: 4,
    child: Column(
      children: [
        Stack(
          children: [
            Image.network(
              meal.imageUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            Positioned(
              bottom: 20,
              right: 10,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 5,
                  horizontal: 10,
                ),
                color: Colors.black54,
                child: Text(
                  '${meal.duration} min',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                meal.title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  _buildInfoChip(
                    context,
                    _getAffordabilityText(meal.affordability),
                    Icons.attach_money,
                  ),
                  const SizedBox(width: 8),
                  _buildInfoChip(
                    context,
                    _getComplexityText(meal.complexity),
                    Icons.work,
                  ),
                  const SizedBox(width: 8),
                  if (meal.isGlutenFree)
                    _buildInfoChip(
                      context,
                      'Gluten Free',
                      Icons.food_bank,
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  ),
);

              },
            ),
    );
  }

  Widget _buildInfoChip(BuildContext context, String text, IconData icon) {
    return Chip(
      label: Text(text),
      avatar: Icon(icon, size: 16),
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
    );
  }

  String _getComplexityText(Complexity complexity) {
    switch (complexity) {
      case Complexity.simple:
        return 'Simple';
      case Complexity.challenging:
        return 'Challenging';
      case Complexity.hard:
        return 'Hard';
      default:
        return 'Unknown';
    }
  }

  String _getAffordabilityText(Affordability affordability) {
    switch (affordability) {
      case Affordability.affordable:
        return 'Affordable';
      case Affordability.pricey:
        return 'Pricey';
      case Affordability.luxurious:
        return 'Luxurious';
      default:
        return 'Unknown';
    }
  }
}