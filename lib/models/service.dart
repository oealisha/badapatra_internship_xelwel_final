class Service {
  final String code;
  final String serviceTypeName;
  final String serviceRecDetail;
  final String fee;
  final String time;
  final String serviceProvider;
  final String complainListen;

  Service({
    required this.code,
    required this.serviceTypeName,
    required this.serviceRecDetail,
    required this.fee,
    required this.time,
    required this.serviceProvider,
    required this.complainListen,
  });

  factory Service.fromJson(Map<String, dynamic> json) {
    return Service(
      code: json['code'] ?? '',
      serviceTypeName: json['service_typename'] ?? '',
      serviceRecDetail: json['service_recdetail'] ?? '',
      fee: json['fee'] ?? '',
      time: json['time'] ?? '',
      serviceProvider: json['service_provider'] ?? '',
      complainListen: json['complain_listen'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'code': code,
      'service_typename': serviceTypeName,
      'service_recdetail': serviceRecDetail,
      'fee': fee,
      'time': time,
      'service_provider': serviceProvider,
      'complain_listen': complainListen,
    };
  }
}
