import 'package:plant_care_client/plant_care_client.dart';

abstract class PlantRepository {
  Future<List<Plant>> listPlants();
  Future<Plant> addPlant({
    required String name,
    required String species,
    required int wateringIntervalDays,
  });
  Future<Plant> waterPlant({required int plantId, String note = 'Watered'});
}

class ServerpodPlantRepository implements PlantRepository {
  ServerpodPlantRepository(this.client);

  final Client client;

  @override
  Future<List<Plant>> listPlants() => client.plant.listPlants();

  @override
  Future<Plant> addPlant({
    required String name,
    required String species,
    required int wateringIntervalDays,
  }) =>
      client.plant.addPlant(
        name: name,
        species: species,
        wateringIntervalDays: wateringIntervalDays,
      );

  @override
  Future<Plant> waterPlant({required int plantId, String note = 'Watered'}) =>
      client.plant.waterPlant(plantId: plantId, note: note);
}
