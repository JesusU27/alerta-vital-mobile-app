import 'package:app_alerta_vital/features/readings/data/reading_devices_api.dart';
import 'package:app_alerta_vital/features/readings/domain/model/reading_device.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReadingDevicesRepository {
  final ReadingDevicesApi api;

  ReadingDevicesRepository(this.api);

  Future<List<ReadingDevice>> getAllReadings() async {
    try {
      final jsonList = await api.getAllReadings();
      return jsonList.map((json) => ReadingDevice.fromJson(json)).toList();
    } catch (e) {
      throw Exception("Error al obtener las lecturas: $e");
    }
  }
}

final readingDevicesRepositoryProvider = Provider<ReadingDevicesRepository>((ref) {
  final api = ref.read(readingDevicesApiProvider);
  return ReadingDevicesRepository(api);
});