class Organization {
  final int? id;
  final String name;
  final String? logo;
  final String? phone;
  final String? email;
  final String? website;

  Organization({
    this.id,
    required this.name,
    this.logo,
    this.phone,
    this.email,
    this.website,
  });

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'name': name,
      'logo': logo,
      'phone': phone,
      'email': email,
      'website': website,
    };

    if (id != null) {
      map['id'] = id;
    }
    return map;
  }

  factory Organization.fromMap(Map<String, dynamic> map) {
    return Organization(
      id: map['id'],
      name: map['name'],
      logo: map['logo'],
      phone: map['phone'],
      email: map['email'],
      website: map['website'],
    );
  }
}
