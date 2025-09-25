import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
            // color: const Color(0xFF8CB462),
        ),
        child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  _buildDrawerItem(Icons.person, "Profile Update", () {}),
                  _buildDrawerItem(Icons.verified, "Account Verify", () {}),
                  _buildDrawerItem(Icons.notifications, "Push Notification", () {}),
                  _buildDrawerItem(Icons.security, "Two Step", () {}),
                  _buildDrawerItem(Icons.api, "API Setting", () {}),
                  _buildDrawerItem(Icons.history, "Recharge History", () {}),
                  _buildDrawerItem(Icons.payment, "Payment History", () {}),
                  _buildDrawerItem(
                      Icons.analytics, "EMI Overview: Check Loan", () {}),
                  _buildDrawerItem(Icons.account_balance_wallet,
                      "Balance and Spending History", () {}),
                  _buildDrawerItem(Icons.lock, "Change Password", () {}),
                  _buildDrawerItem(Icons.exit_to_app, "Logout", () {}),
                  _buildDrawerItem(Icons.language, "Language", () {}),
                  _buildDrawerItem(Icons.share, "Refer Link", () {}),
                  _buildDrawerItem(Icons.support, "Helpline Live SMS", () {}),
                  _buildDrawerItem(Icons.privacy_tip, "Privacy Policy", () {}),
                  _buildDrawerItem(Icons.lock_open, "Access Log", () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable Drawer Item Widget
  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(
        icon,
        color: Colors.black, // Icon color
      ),
      title: Text(
        title,
        style: TextStyle(
          color: Colors.black, // Text color
          fontSize: 16,
        ),
      ),
      onTap: onTap,
    );
  }
}
