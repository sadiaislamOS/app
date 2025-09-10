import 'package:flutter/material.dart';
import 'add_edit_todo.dart';

class TodosScreen extends StatefulWidget {
  const TodosScreen({super.key});

  @override
  State<TodosScreen> createState() => _TodosScreenState();
}

class _TodosScreenState extends State<TodosScreen> {
  List<Map<String, dynamic>> todos = []; 
  String searchQuery = "";
  String filterStatus = "all";
  bool sortAsc = true; 
  bool isDarkMode = false;

  void addTodo(String title, DateTime? dueDate) {
    setState(() { 
      todos.add({
        "id": DateTime.now().toString(),
        "title": title,
        "dueDate": dueDate,
        "completed": false,
      });
    });
  }

  void updateTodo(String id, String newTitle, DateTime? newDueDate) {
    setState(() {
      final index = todos.indexWhere((todo) => todo["id"] == id);
      if (index != -1) {
        todos[index]["title"] = newTitle;
        todos[index]["dueDate"] = newDueDate;
      }
    });
  }

  void toggleComplete(String id) {
    setState(() {
      final index = todos.indexWhere((todo) => todo["id"] == id);
      if (index != -1) {
        todos[index]["completed"] = !todos[index]["completed"];
      }
    });
  }

  void deleteTodo(String id) {
    setState(() {
      todos.removeWhere((todo) => todo["id"] == id);
    });
  }

  List<Map<String, dynamic>> get filteredTodos {
    List<Map<String, dynamic>> filtered = todos
        .where((todo) => todo["title"]
            .toString()
            .toLowerCase()
            .contains(searchQuery.toLowerCase()))
        .toList();

    if (filterStatus == "completed") {
      filtered = filtered.where((todo) => todo["completed"]).toList();
    } else if (filterStatus == "pending") {
      filtered = filtered.where((todo) => !todo["completed"]).toList();
    }

    filtered.sort((a, b) {
      if (a["dueDate"] == null) return 1;
      if (b["dueDate"] == null) return -1;
      return sortAsc
          ? a["dueDate"].compareTo(b["dueDate"])
          : b["dueDate"].compareTo(a["dueDate"]);
    });

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: isDarkMode ? ThemeData.dark() : ThemeData.light(),
      home: Scaffold(
        appBar: AppBar(
          title: const Text("My Todos"),
          backgroundColor: Colors.purple,
          actions: [
            IconButton(
              icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                setState(() {
                  isDarkMode = !isDarkMode;
                });
              },
            ),
          ],
        ),
        body: Column(
          children: [
            // Sch
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: "Search todos...",
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    searchQuery = value;
                  });
                },
              ),
            ),
            // Fil
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                DropdownButton<String>(
                  value: filterStatus,
                  items: const [
                    DropdownMenuItem(value: "all", child: Text("All")),
                    DropdownMenuItem(value: "completed", child: Text("Completed")),
                    DropdownMenuItem(value: "pending", child: Text("Pending")),
                  ],
                  onChanged: (value) {
                    setState(() {
                      filterStatus = value!;
                    });
                  },
                ),
                TextButton.icon(
                  icon: Icon(sortAsc ? Icons.arrow_upward : Icons.arrow_downward),
                  label: const Text("Sort by Date"),
                  onPressed: () {
                    setState(() {
                      sortAsc = !sortAsc;
                    });
                  },
                ),
              ],
            ),
            // Td
            Expanded(
              child: filteredTodos.isEmpty
                  ? const Center(child: Text("No tasks found."))
                  : ListView.builder(
                      itemCount: filteredTodos.length,
                      itemBuilder: (context, index) {
                        final todo = filteredTodos[index];
                        return Card(
                          child: ListTile(
                            title: Text(
                              todo["title"],
                              style: TextStyle(
                                decoration: todo["completed"]
                                    ? TextDecoration.lineThrough
                                    : null,
                              ),
                            ),
                            subtitle: todo["dueDate"] != null
                                ? Text("Due: ${todo["dueDate"].toString().split(" ")[0]}")
                                : null,
                            leading: Checkbox(
                              value: todo["completed"],
                              onChanged: (_) => toggleComplete(todo["id"]),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, color: Colors.blue),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => AddEditTodoScreen(
                                          onSave: (title, dueDate) =>
                                              updateTodo(todo["id"], title, dueDate),
                                          initialTitle: todo["title"],
                                          initialDueDate: todo["dueDate"],
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () => deleteTodo(todo["id"]),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.purple,
          child: const Icon(Icons.add),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddEditTodoScreen(
                  onSave: addTodo,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
