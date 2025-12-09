import 'package:app_alerta_vital/features/readings/domain/model/reading_device.dart';

class ReadingDevicesState {
  final bool isLoading;
  final List<ReadingDevice> readings;
  final String? errorMessage;

  ReadingDevicesState({
    this.isLoading = false,
    this.readings = const [],
    this.errorMessage,
  });

  ReadingDevicesState copyWith({
    bool? isLoading,
    List<ReadingDevice>? readings,
    String? errorMessage,
  }) {
    return ReadingDevicesState(
      isLoading: isLoading ?? this.isLoading,
      readings: readings ?? this.readings,
      errorMessage: errorMessage,
    );
  }

  bool get hasError => errorMessage != null;
  bool get hasReadings => readings.isNotEmpty;
}