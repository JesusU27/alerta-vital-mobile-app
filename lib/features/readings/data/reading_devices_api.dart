import 'package:app_alerta_vital/core/services/dio_provider.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReadingDevicesApi {
  final Dio dio;
  
  ReadingDevicesApi(this.dio);

  Future<List<Map<String, dynamic>>> getAllReadings() async {
    final response = await dio.get('/device/readings/all');

    if (response.statusCode == 200) {
      return List<Map<String, dynamic>>.from(response.data);
    } else {
      throw Exception("Error ${response.statusCode}: ${response.data}");
    }
  }
}

final readingDevicesApiProvider = Provider<ReadingDevicesApi>((ref) {
  final dio = ref.read(dioProvider);
  return ReadingDevicesApi(dio);
});