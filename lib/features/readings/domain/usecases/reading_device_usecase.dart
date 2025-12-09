import 'package:app_alerta_vital/features/readings/data/reading_devices_repository.dart';
import 'package:app_alerta_vital/features/readings/domain/model/reading_device.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetAllReadings {
  final ReadingDevicesRepository repository;

  GetAllReadings(this.repository);

  Future<List<ReadingDevice>> call() async {
    return await repository.getAllReadings();
  }
}

final getAllReadingsProvider = Provider<GetAllReadings>((ref) {
  final repository = ref.read(readingDevicesRepositoryProvider);
  return GetAllReadings(repository);
});