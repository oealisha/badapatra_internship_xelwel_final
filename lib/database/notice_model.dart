class Notice {
  final int id;
  final String notices;
  final String slug;
  final String description;
  final String file;
  final int orgid;

  Notice({
    required this.id,
    required this.notices,
    required this.slug,
    required this.description,
    required this.file,
    required this.orgid,
  });

  factory Notice.fromJson(Map<String, dynamic> json) {
    return Notice(
      id: json['id'],
      notices: json['notices'],
      slug: json['slug'],
      description: json['description'],
      file: json['file'],
      orgid: json['orgid'],
    );
  }
}
