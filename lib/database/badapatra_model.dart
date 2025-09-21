class Badapatra {
  final int? id;
  final String serviceEn;
  final String serviceNe;
  final String? descriptionEn;
  final String? descriptionNe;
  final double fee;
  final int timeDays;
  final String departmentEn;
  final String departmentNe;
  final String? feedback;

  Badapatra({
    this.id,
    required this.serviceEn,
    required this.serviceNe,
    this.descriptionEn,
    this.descriptionNe,
    required this.fee,
    required this.timeDays,
    required this.departmentEn,
    required this.departmentNe,
    this.feedback,
  });

  // Convert to Map for DB
  Map<String, dynamic> toMap() {
    final map = {
      'service_en': serviceEn,
      'service_ne': serviceNe,
      'description_en': descriptionEn,
      'description_ne': descriptionNe,
      'fee': fee,
      'time_days': timeDays,
      'department_en': departmentEn,
      'department_ne': departmentNe,
      'feedback': feedback,
    };
    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  // Create instance from Map
  factory Badapatra.fromMap(Map<String, dynamic> map) {
    return Badapatra(
      id: map['id'] as int?,
      serviceEn: map['service_en'] ?? '',
      serviceNe: map['service_ne'] ?? '',
      descriptionEn: map['description_en'],
      descriptionNe: map['description_ne'],
      fee: (map['fee'] as num?)?.toDouble() ?? 0.0,
      timeDays:
          (map['time_days'] is int)
              ? map['time_days']
              : int.tryParse(map['time_days'].toString()) ?? 0,
      departmentEn: map['department_en'] ?? '',
      departmentNe: map['department_ne'] ?? '',
      feedback: map['feedback'],
    );
  }

  @override
  String toString() {
    return 'Badapatra(id: $id, serviceEn: $serviceEn)';
  }
}
