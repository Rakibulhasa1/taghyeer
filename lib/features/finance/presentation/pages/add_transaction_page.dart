import 'package:flutter/material.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() =>
      _AddTransactionPageState();
}

class _AddTransactionPageState
    extends State<AddTransactionPage> {
  final titleController =
  TextEditingController();

  final amountController =
  TextEditingController();

  bool isExpense = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text('Add Transaction'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            TextField(
              controller: titleController,

              decoration:
              const InputDecoration(
                labelText: 'Title',
                border:
                OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),
            TextField(
              controller: amountController,

              keyboardType:
              TextInputType.number,

              decoration:
              const InputDecoration(
                labelText: 'Amount',
                border:
                OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
height: 48,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child:
                const Text('Save'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}