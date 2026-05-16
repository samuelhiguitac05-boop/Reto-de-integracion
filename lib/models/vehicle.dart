class Vehicle {
  final String id;
  final String brand;
  final String model;
  final int year;
  final String price;
  final String mileage;
  final String plate;
  final String fuel;
  final String transmission;
  final String description;
  final String imageUrl;

  const Vehicle({
    required this.id,
    required this.brand,
    required this.model,
    required this.year,
    required this.price,
    required this.mileage,
    required this.plate,
    required this.fuel,
    required this.transmission,
    required this.description,
    required this.imageUrl,
  });

  Vehicle copyWith({
    String? id,
    String? brand,
    String? model,
    int? year,
    String? price,
    String? mileage,
    String? plate,
    String? fuel,
    String? transmission,
    String? description,
    String? imageUrl,
  }) {
    return Vehicle(
      id: id ?? this.id,
      brand: brand ?? this.brand,
      model: model ?? this.model,
      year: year ?? this.year,
      price: price ?? this.price,
      mileage: mileage ?? this.mileage,
      plate: plate ?? this.plate,
      fuel: fuel ?? this.fuel,
      transmission: transmission ?? this.transmission,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
