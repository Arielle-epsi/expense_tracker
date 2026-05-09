import 'package:flutter/material.dart';
import 'add_expense_screen.dart';
import 'settings_screen.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/expense.dart';

class HomeScreen extends StatefulWidget {
  final String currency;
  final bool darkMode;
  final Function(bool) toggleTheme;
  final Function(String) changeCurrency;

  HomeScreen({
    required this.currency,
    required this.darkMode,
    required this.toggleTheme,
    required this.changeCurrency,
  });

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  List<Expense> expenses = [];

  @override
  void initState() {
    super.initState();
    loadExpenses();
  }

  //  SUPPRIMER
  void deleteExpense(String id) {
    setState(() {
      expenses.removeWhere((exp) => exp.id == id);
    });
    saveExpenses();
  }

  //  CHARGER
  void loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString('expenses');

    if (data == null) return;

    final List decoded = jsonDecode(data);

    setState(() {
      expenses = decoded.map((e) {
        return Expense(
          id: e['id'],
          title: e['title'],
          amount: (e['amount'] as num).toDouble(),
          category: e['category'],
          date: DateTime.parse(e['date']),
        );
      }).toList();
    });
  }

  // SAUVEGARDER
  void saveExpenses() async {
    final prefs = await SharedPreferences.getInstance();

    final data = expenses.map((e) {
      return {
        'id': e.id,
        'title': e.title,
        'amount': e.amount,
        'category': e.category,
        'date': e.date.toIso8601String(),
      };
    }).toList();

    prefs.setString('expenses', jsonEncode(data));
  }

  // ➕ AJOUTER
  void addExpense(String title, double amount, String category, DateTime date) {
    setState(() {
      expenses.add(
        Expense(
          id: DateTime.now().toString(),
          title: title,
          amount: amount,
          category: category,
          date: date,
        ),
      );
    });

    saveExpenses();
  }

  //  UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mes dépenses"),
        actions: [
          IconButton(
            icon: Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsScreen(
                    darkMode: widget.darkMode,
                    currency: widget.currency,
                    toggleTheme: widget.toggleTheme,
                    changeCurrency: widget.changeCurrency,
                  )
                ),
              );
            },
          ),
        ],
      ),

      body: expenses.isEmpty
          ? Center(child: Text("Aucune dépense"))
          : ListView.builder(
              itemCount: expenses.length,
              itemBuilder: (ctx, index) {
                final exp = expenses[index];

                return Card(
                  child: ListTile(
                    title: Text(exp.title),
                    subtitle: Text(
                      "${exp.category} • ${exp.date.toLocal().toString().split(' ')[0]}",
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          "${exp.amount.toStringAsFixed(2)} ${widget.currency}",
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.red),
                          onPressed: () => deleteExpense(exp.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddExpenseScreen(addExpense: addExpense),
            ),
          );
        },
      ),
    );
  }
}