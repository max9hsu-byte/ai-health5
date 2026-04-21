class HealthCategory {
  final String code;
  final String nameZh;
  final String nameEn;
  final int sortOrder;
  final bool enabled;

  const HealthCategory({
    required this.code,
    required this.nameZh,
    required this.nameEn,
    required this.sortOrder,
    required this.enabled,
  });
}
