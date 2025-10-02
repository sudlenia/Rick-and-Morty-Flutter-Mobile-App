class OriginDto {
  final String name;
  final String url;

  OriginDto({required this.name, required this.url});

  factory OriginDto.fromJson(Map<String, dynamic> json) =>
      OriginDto(name: json["name"], url: json["url"]);
}
