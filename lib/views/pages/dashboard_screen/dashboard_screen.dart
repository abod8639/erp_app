
// import 'package:erp_app/main.dart';
import 'package:erp_app/views/pages/dashboard_screen/widgets/activity_item.dart';
import 'package:erp_app/views/pages/dashboard_screen/widgets/kpi_card.dart';
import 'package:erp_app/views/pages/dashboard_screen/widgets/nav_item.dart';
import 'package:erp_app/views/pages/dashboard_screen/widgets/quick_actionItem.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 24,
                      backgroundColor: Color(0xFFFFD1A1),
                      child: Icon(Icons.person, color: Colors.brown),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'DASHBOARD',
                          style: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                        const Text(
                          'Welcome back, Admin',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1A2436),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Badge(
                        child: Icon(Icons.notifications_none_rounded, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),

              // Search Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Container(
                  height: 55,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A2436),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: Colors.grey.shade500),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Search projects or invoices...',
                            hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 14),
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      Icon(Icons.tune_rounded, color: Colors.blue.shade600),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // KPI Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'KEY PERFORMANCE INDICATORS',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      'View All',
                      style: TextStyle(color: Colors.blue.shade400, fontSize: 11),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              SizedBox(
                height: 180,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.only(left: 20),
                  children: const [
                    KPICard(
                      icon: Icons.account_balance_wallet_outlined,
                      label: 'Monthly Revenue',
                      value: '\$42,580.00',
                      trend: '+12.5%',
                      trendUp: true,
                    ),
                    KPICard(
                      icon: Icons.assignment_outlined,
                      label: 'Active Projects',
                      value: '18',
                      trend: '',
                      trendUp: true,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Quick Actions
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  'QUICK ACTIONS',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    QuickActionItem(icon: Icons.add_business_outlined, label: 'New Client', color: Colors.blue),
                    QuickActionItem(icon: Icons.receipt_long_outlined, label: 'Invoice', color: Colors.black),
                    QuickActionItem(icon: Icons.person_add_outlined, label: 'Add User', color: Colors.purple),
                    QuickActionItem(icon: Icons.bar_chart_outlined, label: 'Reports', color: Colors.orange),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Recent Activities
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'RECENT ACTIVITIES',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                    Text(
                      'Clear Log',
                      style: TextStyle(color: Colors.blue.shade400, fontSize: 11),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: const [
                  ActivityItem(
                    icon: Icons.check_circle_outline,
                    iconColor: Colors.blue,
                    title: 'Invoice #INV-2024-001',
                    subtitle: 'Marked as paid by System',
                    time: '2m ago',
                    amount: '+\$1,250',
                  ),
                  ActivityItem(
                    icon: Icons.folder_open_outlined,
                    iconColor: Colors.blue,
                    title: 'Project "Skyline Hub"',
                    subtitle: 'New project created by Sarah',
                    time: '45m ago',
                  ),
                  ActivityItem(
                    icon: Icons.warning_amber_rounded,
                    iconColor: Colors.red,
                    title: 'Security Alert',
                    subtitle: 'Unusual login attempt from HK',
                    time: '1h ago',
                  ),
                  ActivityItem(
                    icon: Icons.sync,
                    iconColor: Colors.grey,
                    title: 'System Backup',
                    subtitle: 'Nightly sync completed',
                    time: '3h ago',
                  ),
                ],
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomNavigationBar: Container(
        height: 80,
        decoration: const BoxDecoration(
          color: Color(0xFF0F172A),
          border: Border(top: BorderSide(color: Colors.white10, width: 0.5)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const NavItem(icon: Icons.grid_view_rounded, label: 'Home', isActive: true),
            const NavItem(icon: Icons.wallet_outlined, label: 'Finance'),
            const SizedBox(width: 40), // Space for FAB
            const NavItem(icon: Icons.dashboard_customize_outlined, label: 'Modules'),
            const NavItem(icon: Icons.settings_outlined, label: 'Settings'),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        shape: const CircleBorder(),
        backgroundColor: Colors.blue.shade600,
        child: const Icon(Icons.add, color: Colors.white, size: 30),
      ),
    );
  }
}
