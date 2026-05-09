import 'package:flutter/material.dart';

// 📂 Liste des catégories
final List<String> categories = [
  "Alimentation",
  "Transport",
  "Loisirs",
  "Factures",
  "Shopping"
];

class AddExpenseScreen extends StatefulWidget {

  final Function addExpense;

  AddExpenseScreen({required this.addExpense});

  @override
  _AddExpenseScreenState createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {

  final _formKey = GlobalKey<FormState>();

  String title = '';
  double amount = 0;

  String? selectedCategory;

  DateTime selectedDate = DateTime.now();

  // ✅ Fonction pour ajouter la dépense
  void submit() {

    if (_formKey.currentState!.validate()) {

      _formKey.currentState!.save();

      widget.addExpense(
        title,
        amount,
        selectedCategory!,
        selectedDate,
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text("Ajouter une dépense"),
      ),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: Form(
          key: _formKey,

          child: Column(
            children: [

              // 📝 NOM
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Nom",
                ),

                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Champ obligatoire";
                  }
                  return null;
                },

                onSaved: (value) {
                  title = value!;
                },
              ),

              SizedBox(height: 15),

              // 💰 MONTANT
              TextFormField(
                decoration: InputDecoration(
                  labelText: "Montant",
                ),

                keyboardType: TextInputType.number,

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Champ obligatoire";
                  }

                  if (double.tryParse(value) == null) {
                    return "Nombre invalide";
                  }

                  return null;
                },

                onSaved: (value) {
                  amount = double.parse(value!);
                },
              ),

              SizedBox(height: 15),

              // 📂 CATÉGORIE
              DropdownButtonFormField<String>(

                decoration: InputDecoration(
                  labelText: "Catégorie",
                ),

                value: selectedCategory,

                items: categories.map((cat) {

                  return DropdownMenuItem(
                    value: cat,
                    child: Text(cat),
                  );

                }).toList(),

                onChanged: (value) {

                  setState(() {
                    selectedCategory = value!;
                  });
                },

                validator: (value) {

                  if (value == null || value.isEmpty) {
                    return "Champ obligatoire";
                  }

                  return null;
                },
              ),

              SizedBox(height: 25),

              // ➕ BOUTON AJOUTER
              ElevatedButton(
                onPressed: submit,
                child: Text("Ajouter"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}