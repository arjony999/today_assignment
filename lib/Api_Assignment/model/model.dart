class Recipe {
  String? title;
  List<String>? ingredients;
  String? steps;

  Recipe({this.title, this.ingredients, this.steps});

  Recipe.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    ingredients = json['ingredients'].cast<String>();
    steps = json['steps'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['title'] = this.title;
    data['ingredients'] = this.ingredients;
    data['steps'] = this.steps;
    return data;
  }
}
