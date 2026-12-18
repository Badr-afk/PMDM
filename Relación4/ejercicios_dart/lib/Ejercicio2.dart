class Restaurant {
  const Restaurant({
    required this.name,
    required this.cuisine,
    required this.ratings,
  });
  final String name;
  final String cuisine;
  final List<double> ratings;

  int numeroRatings() {
    return ratings.length;
  }

  void agregarRating(double rating) {
    ratings.add(rating);
  }

  void agregarRatings(List<double> nuevos) {
    ratings.addAll(nuevos);
  }

  double calcularMedia() {
    if (ratings.isEmpty) {
      return 0;
    }
    double suma = 0;

    for (double rating in ratings) {
      suma += rating;
    }
    return suma / ratings.length;
  }
}

void main() {
  Restaurant restaurante = Restaurant(
    name: "Restaurante Sol",
    cuisine: "Mediterránea",
    ratings: [4.5, 3.5, 5.0],
  );

  restaurante.agregarRating(4.0);
  restaurante.agregarRatings([3.0, 5.0]);

  print("Número de ratings: ${restaurante.numeroRatings()}");
  print("Media: ${restaurante.calcularMedia()}");
}
