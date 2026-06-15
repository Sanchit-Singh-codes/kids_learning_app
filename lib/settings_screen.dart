import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool soundEnabled = true;
  bool musicEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.settings,
                    color: Colors.white,
                    size: 50,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "App Settings",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            SwitchListTile(
              value: soundEnabled,
              title: const Text("Sound Effects"),
              subtitle: const Text("Enable app sounds"),
              secondary: const Icon(Icons.volume_up),
              onChanged: (value) {
                setState(() {
                  soundEnabled = value;
                });
              },
            ),

            SwitchListTile(
              value: musicEnabled,
              title: const Text("Background Music"),
              subtitle: const Text("Enable background music"),
              secondary: const Icon(Icons.music_note),
              onChanged: (value) {
                setState(() {
                  musicEnabled = value;
                });
              },
            ),

            const Divider(),

            const ListTile(
              leading: Icon(Icons.dark_mode),
              title: Text("Dark Mode"),
              subtitle: Text("Coming Soon"),
            ),

            const ListTile(
              leading: Icon(Icons.refresh),
              title: Text("Reset Progress"),
              subtitle: Text("Coming Soon"),
            ),

            const ListTile(
              leading: Icon(Icons.info),
              title: Text("App Version"),
              subtitle: Text("1.0.0"),
            ),
          ],
        ),
      ),
    );
  }
}