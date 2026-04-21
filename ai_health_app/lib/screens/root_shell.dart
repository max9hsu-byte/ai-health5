import 'package:flutter/material.dart';
import '../core/utils/responsive.dart';
import '../state/app_state.dart';
import 'dashboard_page.dart';
import 'records_page.dart';
import 'analysis_page.dart';
import 'profile_page.dart';

class RootShell extends StatefulWidget {
  final AppState state;
  const RootShell({super.key, required this.state});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardPage(state: widget.state),
      RecordsPage(state: widget.state),
      AnalysisPage(state: widget.state),
      ProfilePage(state: widget.state),
    ];

    if (context.isTablet) {
      return Scaffold(
        body: Row(
          children: [
            NavigationRail(
              selectedIndex: index,
              onDestinationSelected: (i) => setState(() => index = i),
              labelType: NavigationRailLabelType.all,
              destinations: const [
                NavigationRailDestination(icon: Icon(Icons.home_outlined), label: Text('首頁')),
                NavigationRailDestination(icon: Icon(Icons.monitor_heart_outlined), label: Text('紀錄')),
                NavigationRailDestination(icon: Icon(Icons.analytics_outlined), label: Text('分析')),
                NavigationRailDestination(icon: Icon(Icons.person_outline), label: Text('我的')),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: pages[index]),
          ],
        ),
      );
    }

    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (i) => setState(() => index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: '首頁'),
          NavigationDestination(icon: Icon(Icons.monitor_heart_outlined), label: '紀錄'),
          NavigationDestination(icon: Icon(Icons.analytics_outlined), label: '分析'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: '我的'),
        ],
      ),
    );
  }
}
