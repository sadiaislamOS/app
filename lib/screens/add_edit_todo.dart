import 'package:flutter/material.dart';

class AddEditTodoScreen extends StatefulWidget {
  final void Function(String, DateTime?) onSave;
  final String? initialTitle;
  final DateTime? initialDueDate;

  const AddEditTodoScreen({
    super.key,
    required this.onSave,
    this.initialTitle,
    this.initialDueDate,
  });

  @override
  State<AddEditTodoScreen> createState() => _AddEditTodoScreenState();
}

class _AddEditTodoScreenState extends State<AddEditTodoScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  DateTime? _dueDate;

  @override
  void initState() {
    super.initState();
    _titleController =
        TextEditingController(text: widget.initialTitle ?? "");
    _dueDate = widget.initialDueDate;
  }

  void _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _dueDate ?? now,
      firstDate: now,
      lastDate: DateTime(now.year + 5),
    );
    if (picked != null) {
      setState(() {
        _dueDate = picked;
      });
    }
  }

  void _save() {
    if (_formKey.currentState!.validate()) {
      widget.onSave(_titleController.text, _dueDate);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.initialTitle == null ? "Add Todo" : "Edit Todo"),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(labelText: "Task Title"),
                validator: (value) =>
                    value == null || value.isEmpty ? "Enter a task title" : null,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _dueDate == null
                          ? "No due date chosen"
                          : "Due: ${_dueDate.toString().split(" ")[0]}",
                    ),
                  ),
                  ElevatedButton(
                    onPressed: _pickDate,
                    child: const Text("Pick Date"),
                  ),
                ],
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.purple,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: _save,
                child: const Text("Save Task"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
