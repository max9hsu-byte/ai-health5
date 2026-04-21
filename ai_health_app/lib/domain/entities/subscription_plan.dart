class SubscriptionPlan {
  final String planId;
  final String nameZh;
  final String nameEn;
  final String billingType;
  final double priceUsd;
  final double priceTwd;
  final String description;
  final List<String> featureCodes;
  final bool active;

  const SubscriptionPlan({
    required this.planId,
    required this.nameZh,
    required this.nameEn,
    required this.billingType,
    required this.priceUsd,
    required this.priceTwd,
    required this.description,
    required this.featureCodes,
    required this.active,
  });
}
