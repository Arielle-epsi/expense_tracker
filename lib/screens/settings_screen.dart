import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {

  final bool darkMode;
  final String currency;
  final Function(bool) toggleTheme;
  final Function(String) changeCurrency;

  SettingsScreen({
    required this.darkMode,
    required this.currency,
    required this.toggleTheme,
    required this.changeCurrency,
  });

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}
class _SettingsScreenState extends State<SettingsScreen> {

  bool darkMode = false;

  String currency = "€";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Paramètres"),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            // 🌙 Dark mode
           SwitchListTile(
  title: Text("Mode sombre"),
  value: widget.darkMode,
  onChanged: (value) {
    widget.toggleTheme(value);
  },
),
            

            SizedBox(height: 20),

            // 💱 Devise
            DropdownButtonFormField<String>(
  value: widget.currency,
  decoration: InputDecoration(
    labelText: "Devise",
  ),
  items: ["€", "\$"].map((devise) {
    return DropdownMenuItem(
      value: devise,
      child: Text(devise),
    );
  }).toList(),
  onChanged: (value) {
    widget.changeCurrency(value!);
  },
),
        
            
          ],
        ),
      ),
    );
  }
}