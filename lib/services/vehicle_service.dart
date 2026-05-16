import 'package:uuid/uuid.dart';
import '../models/vehicle.dart';

class VehicleService {
  VehicleService._internal();

  static final VehicleService instance = VehicleService._internal();

  final Uuid _uuid = const Uuid();

  final List<Vehicle> _vehicles = [
    const Vehicle(
      id: 'seed-1',
      brand: 'Toyota',
      model: 'Corolla',
      year: 2022,
      price: '78.000.000',
      mileage: '24.000',
      plate: 'ABC123',
      fuel: 'Gasolina',
      transmission: 'Automática',
      description:
          'Sedán confiable, cómodo y económico. Ideal para estudio, trabajo y ciudad.',
      imageUrl: 'https://placehold.co/1200x800?text=Toyota+Corolla',
    ),
    const Vehicle(
      id: 'seed-2',
      brand: 'Kia',
      model: 'Sportage',
      year: 2021,
      price: '102.000.000',
      mileage: '31.500',
      plate: 'DEF456',
      fuel: 'Gasolina',
      transmission: 'Automática',
      description:
          'SUV con buena presencia, espacio interior amplio y estilo moderno.',
      imageUrl: 'https://placehold.co/1200x800?text=Kia+Sportage',
    ),
    const Vehicle(
      id: 'seed-3',
      brand: 'Mazda',
      model: '3',
      year: 2023,
      price: '115.000.000',
      mileage: '11.800',
      plate: 'GHI789',
      fuel: 'Gasolina',
      transmission: 'Automática',
      description:
          'Carro con diseño elegante y sensación más premium, cómodo para uso diario.',
      imageUrl: 'https://placehold.co/1200x800?text=Mazda+3',
    ),
  ];

  Future<List<Vehicle>> getAllVehicles() async {
    return List.unmodifiable(_vehicles);
  }

  Future<void> saveVehicle(Vehicle vehicle) async {
    await Future.delayed(const Duration(milliseconds: 500));

    final newVehicle =
        vehicle.id.isEmpty ? vehicle.copyWith(id: _uuid.v4()) : vehicle;

    final index = _vehicles.indexWhere((item) => item.id == newVehicle.id);

    if (index == -1) {
      _vehicles.insert(0, newVehicle);
    } else {
      _vehicles[index] = newVehicle;
    }
  }

  Future<void> deleteVehicle(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _vehicles.removeWhere((item) => item.id == id);
  }
}
