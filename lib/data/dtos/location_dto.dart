class LocationDto {
  final String name;
  final String url;

  LocationDto({required this.name, required this.url});

  factory LocationDto.fromJson(Map<String, dynamic> json) =>
      LocationDto(name: json["name"], url: json["url"]);
}
