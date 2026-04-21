class HealthSubcategory {
  final String id;
  final String categoryCode;
  final String nameZh;
  final String nameEn;
  final int sortOrder;
  final String? description;

  const HealthSubcategory({
    required this.id,
    required this.categoryCode,
    required this.nameZh,
    required this.nameEn,
    required this.sortOrder,
    this.description,
  });
}
