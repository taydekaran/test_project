import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';


void main() {
  runApp(const MyApp());
}

/* ================= APP ================= */

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDarkMode = false;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool('isDarkMode') ?? false;
    });
  }

  Future<void> _toggleTheme(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', value);
    setState(() {
      _isDarkMode = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: SettingsScreen(
        isDarkMode: _isDarkMode,
        onThemeChanged: _toggleTheme,
      ),
    );
  }
}

/* ================= SETTINGS SCREEN ================= */

class SettingsScreen extends StatefulWidget {
  final bool isDarkMode;
  final Function(bool) onThemeChanged;

  const SettingsScreen({
    super.key,
    required this.isDarkMode,
    required this.onThemeChanged,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _category = "General";

  @override
  void initState() {
    super.initState();
    _loadCategory();
  }

  Future<void> _loadCategory() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _category = prefs.getString('category') ?? "General";
    });
  }

  Future<void> _setCategory(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('category', value);
    setState(() {
      _category = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🌙 Dark Mode Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: Icon(
                  widget.isDarkMode
                      ? Icons.dark_mode
                      : Icons.light_mode,
                  size: 28,
                ),
                title: const Text(
                  "Dark Mode",
                  style: TextStyle(fontSize: 18),
                ),
                trailing: Switch(
                  value: widget.isDarkMode,
                  onChanged: widget.onThemeChanged,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 📂 Default Category Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: const Icon(Icons.category, size: 28),
                title: const Text(
                  "Default Category",
                  style: TextStyle(fontSize: 18),
                ),
                trailing: DropdownButton<String>(
                  value: _category,
                  underline: const SizedBox(),
                  items: const [
                    DropdownMenuItem(
                      value: "General",
                      child: Text("General"),
                    ),
                    DropdownMenuItem(
                      value: "Work",
                      child: Text("Work"),
                    ),
                    DropdownMenuItem(
                      value: "Personal",
                      child: Text("Personal"),
                    ),
                  ],
                  onChanged: (value) {
                    _setCategory(value!);
                  },
                ),
              ),
            ),

            const SizedBox(height: 40),

            // ℹ Info Text
            Text(
              "Preferences are saved permanently\nand restored on app restart",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
