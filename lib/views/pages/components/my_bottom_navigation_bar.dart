import 'package:erp_app/views/pages/dashboard_screen/widgets/nav_item.dart';
import 'package:flutter/material.dart';

Widget myBottomNavigationBar() {
return Container(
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
      
    );
  }
      