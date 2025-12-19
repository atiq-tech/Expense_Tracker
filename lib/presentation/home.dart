
import 'package:flutter/material.dart';
import 'dashboard/dashboard_screen.dart';
import 'add_transaction/add_transaction_screen.dart';
import 'analytics/analytics_screen.dart';
import 'currency/currency_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int myScreen = 0;

  final myScreenList = const [
    DashboardScreen(),
    AddTransactionScreen(),
    AnalyticsScreen(),
    CurrencyScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: myScreen, children: myScreenList),
      bottomNavigationBar: NavigationBar(
        selectedIndex: myScreen,
        onDestinationSelected: (i) => setState(() => myScreen = i),
        destinations: const [
          NavigationDestination(icon: Text("🏠"), label: 'Dashboard'),
          NavigationDestination(icon: Text("➕"), label: 'Add'),
          NavigationDestination(icon: Text("📊"), label: 'Analytics'),
          NavigationDestination(icon: Text("💱"), label: 'Currency'),
        ],
      ),
    );
  }
}
