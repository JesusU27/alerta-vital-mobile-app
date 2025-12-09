class ReadingDevice {
  final int id;
  final int spO2;
  final int pulse;
  final int bpDiastolic;
  final int bpSystolic;
  final DateTime createdAt;

  ReadingDevice({
    required this.id,
    required this.spO2,
    required this.pulse,
    required this.bpDiastolic,
    required this.bpSystolic,
    required this.createdAt,
  });

  factory ReadingDevice.fromJson(Map<String, dynamic> json) {
    return ReadingDevice(
      id: json['id'] as int,
      spO2: json['spO2'] as int,
      pulse: json['pulse'] as int,
      bpDiastolic: json['bpDiastolic'] as int,
      bpSystolic: json['bpSystolic'] as int,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'spO2': spO2,
      'pulse': pulse,
      'bpDiastolic': bpDiastolic,
      'bpSystolic': bpSystolic,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'ReadingDevice(id: $id, spO2: $spO2, pulse: $pulse, bp: $bpSystolic/$bpDiastolic, createdAt: $createdAt)';
  }
}