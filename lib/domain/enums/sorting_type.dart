enum SortingType {
  without('without', 'Without sorting'),
  name('name', 'By name'),
  species('species', 'By species');

  const SortingType(this.value, this.displayName);
  final String value;
  final String displayName;

  static SortingType fromValue(String value) {
    return SortingType.values.firstWhere(
      (e) => e.value == value,
      orElse: () => SortingType.without,
    );
  }
}
