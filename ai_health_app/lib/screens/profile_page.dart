import 'package:flutter/material.dart';
import '../widgets/section_card.dart';
import '../data/seed/subscription_plans_seed.dart';
import '../data/seed/enterprise_plans_seed.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.state});
  final dynamic state;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('我的', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('個人訂閱方案', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...subscriptionPlans.map((e) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(e.nameZh),
                subtitle: Text(e.description),
                trailing: Text('NT\$${e.priceTwd.toStringAsFixed(0)}'),
              )),
            ],
          ),
        ),
        const SizedBox(height: 16),
        SectionCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('企業 ESG 方案', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              ...enterprisePlans.map((e) => ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(e.nameZh),
                subtitle: Text('最多 ${e.maxUsers} 人'),
                trailing: Text('NT\$${e.annualPriceTwd.toStringAsFixed(0)} / 年'),
              )),
            ],
          ),
        ),
      ],
    );
  }
}
