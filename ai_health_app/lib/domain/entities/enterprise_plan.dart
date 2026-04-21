class EnterprisePlan {
  final String planId;
  final String nameZh;
  final int maxUsers;
  final double annualPriceTwd;
  final List<String> featureCodes;
  final bool includesEsgDashboard;
  final bool includesTagManagement;
  final bool includesAnonymousExport;
  final bool includesServerSync;

  const EnterprisePlan({
    required this.planId,
    required this.nameZh,
    required this.maxUsers,
    required this.annualPriceTwd,
    required this.featureCodes,
    required this.includesEsgDashboard,
    required this.includesTagManagement,
    required this.includesAnonymousExport,
    required this.includesServerSync,
  });
}
