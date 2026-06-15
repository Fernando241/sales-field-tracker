import 'package:flutter/material.dart';

import '../features/products/presentation/pages/products_page.dart';
import '../features/routes/presentation/pages/routes_page.dart';
import '../features/strategies/presentation/pages/strategies_page.dart';
import '../features/daily_sessions/presentation/pages/daily_sessions_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      (
        title: 'Products',
        icon: Icons.inventory_2_outlined,
      ),
      (
        title: 'Routes',
        icon: Icons.route_outlined,
      ),
      (
        title: 'Strategies',
        icon: Icons.psychology_outlined,
      ),
      (
        title: 'Daily Sessions',
        icon: Icons.calendar_today_outlined,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sales Field Tracker'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          itemCount: menuItems.length,
          gridDelegate:
              const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
          ),
          itemBuilder: (context, index) {
            final item = menuItems[index];

            return Card(
              elevation: 3,
              child: InkWell(
                borderRadius:
                    BorderRadius.circular(12),
                onTap: () {
                  if (item.title ==
                      'Products') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const ProductsPage(),
                      ),
                    );
                  }

                  if (item.title ==
                      'Routes') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const RoutesPage(),
                      ),
                    );
                  }

                  if (item.title ==
                      'Strategies') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const StrategiesPage(),
                      ),
                    );
                  }

                  if (item.title ==
                      'Daily Sessions') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const DailySessionsPage(),
                      ),
                    );
                  }
                },
                child: Column(
                  mainAxisAlignment:
                      MainAxisAlignment.center,
                  children: [
                    Icon(
                      item.icon,
                      size: 48,
                    ),
                    const SizedBox(
                      height: 12,
                    ),
                    Text(
                      item.title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}