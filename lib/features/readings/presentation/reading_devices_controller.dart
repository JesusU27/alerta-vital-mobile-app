
import 'package:app_alerta_vital/features/readings/domain/usecases/reading_device_usecase.dart';
import 'package:app_alerta_vital/features/readings/presentation/reading_devices_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final readingDevicesControllerProvider =
    NotifierProvider<ReadingDevicesController, ReadingDevicesState>(
  ReadingDevicesController.new,
);

class ReadingDevicesController extends Notifier<ReadingDevicesState> {
  @override
  ReadingDevicesState build() => ReadingDevicesState();

  Future<void> loadReadings() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      final useCase = ref.read(getAllReadingsProvider);
      final readings = await useCase();
      
      state = state.copyWith(
        isLoading: false,
        readings: readings,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: "Error al cargar lecturas: $e",
      );
    }
  }

  void clearError() {
    state = state.copyWith(errorMessage: null);
  }
}