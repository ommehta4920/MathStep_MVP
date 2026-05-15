import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/theme_provider.dart';
import '../../core/widgets/custom_app_bar.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget cardTile({required Widget child}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 2,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: const CustomAppBar(title: "Settings"),
      body: ListView(
        children: [
          // 🔹 Appearance
          sectionTitle("Appearance"),

          cardTile(
            child: SwitchListTile(
              secondary: const Icon(Icons.dark_mode),
              title: const Text(
                "Dark Mode",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text("Coming soon"),
              value: themeProvider.isDark,
              onChanged: null, // disabled
            ),
          ),

          // 🔹 Upcoming Features
          sectionTitle("Upcoming Features"),

          cardTile(
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.history),
                  title: Text(
                    "Calculation History",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Review your past calculations"),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.share),
                  title: Text(
                    "Share Results",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Share solutions with friends"),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.widgets),
                  title: Text(
                    "Home Screen Widget",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text("Quick access to calculator"),
                ),
              ],
            ),
          ),

          // 🔹 About
          sectionTitle("About Us"),

          cardTile(
            child: const ListTile(
              leading: Icon(Icons.info_outline),
              title: Text(
                "Math Calculator Suite",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                "A simple and powerful app to solve math problems step-by-step and make learning easy.\n\nVersion 1.0.0",
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}