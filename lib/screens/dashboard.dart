import 'package:flutter/material.dart';
import 'account.dart';
import '../widgets/dashboard_header.dart';
import '../widgets/custom_bottom_nav.dart';
import '../widgets/icon_button_widget.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          const DashboardHeader(),
          const SizedBox(height: 40),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFinanceSection(context),
                  const SizedBox(height: 20),
                  _buildOrdersSection(context),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const CustomBottomNav(currentIndex: 0),
    );
  }

  Widget _buildFinanceSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'Finance & Work',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButtonWidget(
                    emoji: '💰',
                    label: 'Expenses',
                    onTap: () {},
                  ),
                  IconButtonWidget(
                    emoji: '🏦',
                    label: 'Account',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AccountScreen(),
                        ),
                      );
                    },
                  ),
                  IconButtonWidget(
                    emoji: '📅',
                    label: 'Late Work',
                    badge: '123',
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButtonWidget(
                    emoji: '📝',
                    label: 'Order List',
                    onTap: () {},
                  ),
                  IconButtonWidget(
                    emoji: '📦',
                    label: 'Ready Packet',
                    badge: '123',
                    onTap: () {},
                  ),
                  IconButtonWidget(
                    emoji: '📋',
                    label: 'Rejected Work',
                    badge: '123',
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            'Orders & Employees',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButtonWidget(
                    emoji: '➕',
                    label: 'New Order',
                    onTap: () {},
                  ),
                  IconButtonWidget(
                    emoji: '⚠️',
                    label: 'Order Limit',
                    onTap: () {},
                  ),
                  IconButtonWidget(
                    emoji: '📱',
                    label: 'Scan Work',
                    onTap: () {},
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButtonWidget(
                    emoji: '👤',
                    label: 'Attendance',
                    onTap: () {},
                  ),
                  IconButtonWidget(
                    emoji: '👥',
                    label: 'Employees',
                    onTap: () {},
                  ),
                  IconButtonWidget(
                    emoji: '😊',
                    label: 'Leave requests',
                    badge: '123',
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
