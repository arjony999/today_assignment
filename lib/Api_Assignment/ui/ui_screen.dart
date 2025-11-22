import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:live_test2/Api_Assignment/food_recipes_list.dart';

import '../model/model.dart';

class RecipeList extends StatelessWidget {
  const RecipeList({super.key});

  List<Recipe> parseRecipes(String jsonString) {
    final List<dynamic> data = json.decode(jsonString);
    return data.map((item) => Recipe.fromJson(item)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final recipes = parseRecipes(recipeJson);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Recipe List',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: recipes.length,
        itemBuilder: (_, index) {
          return ListTile(
            title: Card(
              elevation: 3,
              child: Text(
                recipes[index].title.toString(),
                style: TextStyle(color: Colors.purple),
              ),
            ),
            leading: Icon(Icons.restaurant_menu),
          );
        },
      ),
    );
  }
}
