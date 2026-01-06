import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TodoProvider(),
      child: const MyApp(),
    ),
  );
}

/// 🌟 ROOT APP
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Beautiful Todo',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const TodoScreen(),
    );
  }
}

/// 📦 MODEL
class Todo {
  String title;
  String description;
  DateTime dueDate;
  String priority;
  bool isCompleted;

  Todo({
    required this.title,
    required this.description,
    required this.dueDate,
    required this.priority,
    this.isCompleted = false,
  });
}

/// 🔄 PROVIDER (CRUD)
class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  void addTodo(Todo todo) {
    _todos.add(todo);
    notifyListeners();
  }

  void updateTodo(int index, Todo todo) {
    _todos[index] = todo;
    notifyListeners();
  }

  void toggleStatus(int index) {
    _todos[index].isCompleted = !_todos[index].isCompleted;
    notifyListeners();
  }

  void removeTodo(int index) {
    _todos.removeAt(index);
    notifyListeners();
  }
}

/// 🏠 MAIN SCREEN
class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  Color priorityColor(String p) {
    if (p == 'High') return Colors.red;
    if (p == 'Low') return Colors.green;
    return Colors.orange;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Tasks"),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: const Text("Add Task"),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditTaskForm()),
          );
        },
      ),

      body: Consumer<TodoProvider>(
        builder: (context, provider, _) {
          if (provider.todos.isEmpty) {
            return const Center(
              child: Text(
                "✨ No tasks yet\nTap + to add",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: provider.todos.length,
            itemBuilder: (context, index) {
              final task = provider.todos[index];

              return Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: ListTile(
                  leading: Checkbox(
                    value: task.isCompleted,
                    onChanged: (_) =>
                        context.read<TodoProvider>().toggleStatus(index),
                  ),

                  title: Text(
                    task.title,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),

                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(task.description),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Chip(
                            label: Text(task.priority),
                            backgroundColor:
                            priorityColor(task.priority).withOpacity(0.15),
                            labelStyle: TextStyle(
                                color: priorityColor(task.priority)),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            "📅 ${task.dueDate.day}/${task.dueDate.month}/${task.dueDate.year}",
                          ),
                        ],
                      ),
                    ],
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.indigo),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AddEditTaskForm(
                                todo: task,
                                index: index,
                              ),
                            ),
                          );
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          context.read<TodoProvider>().removeTodo(index);
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// ✍️ ADD / EDIT FORM
class AddEditTaskForm extends StatefulWidget {
  final Todo? todo;
  final int? index;

  const AddEditTaskForm({this.todo, this.index, super.key});

  @override
  State<AddEditTaskForm> createState() => _AddEditTaskFormState();
}

class _AddEditTaskFormState extends State<AddEditTaskForm> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _title;
  late TextEditingController _desc;
  late TextEditingController _date;

  DateTime? _selectedDate;
  String _priority = 'Medium';

  @override
  void initState() {
    super.initState();

    _title = TextEditingController(text: widget.todo?.title ?? '');
    _desc = TextEditingController(text: widget.todo?.description ?? '');
    _date = TextEditingController();

    if (widget.todo != null) {
      _selectedDate = widget.todo!.dueDate;
      _priority = widget.todo!.priority;
      _date.text =
      "${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}";
    }
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (d != null) {
      setState(() {
        _selectedDate = d;
        _date.text = "${d.day}/${d.month}/${d.year}";
      });
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate() && _selectedDate != null) {
      final todo = Todo(
        title: _title.text,
        description: _desc.text,
        dueDate: _selectedDate!,
        priority: _priority,
        isCompleted: widget.todo?.isCompleted ?? false,
      );

      final provider = context.read<TodoProvider>();

      if (widget.todo == null) {
        provider.addTodo(todo);
      } else {
        provider.updateTodo(widget.index!, todo);
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:
      AppBar(title: Text(widget.todo == null ? "Add Task" : "Edit Task")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _title,
                decoration: const InputDecoration(
                  labelText: "Title",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v == null || v.isEmpty ? "Enter title" : null,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _desc,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Description",
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                v == null || v.isEmpty ? "Enter description" : null,
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _date,
                readOnly: true,
                onTap: _pickDate,
                decoration: const InputDecoration(
                  labelText: "Due Date",
                  suffixIcon: Icon(Icons.calendar_today),
                  border: OutlineInputBorder(),
                ),
                validator: (_) =>
                _selectedDate == null ? "Select date" : null,
              ),

              const SizedBox(height: 16),

              DropdownButtonFormField<String>(
                value: _priority,
                items: ['High', 'Medium', 'Low']
                    .map((p) =>
                    DropdownMenuItem(value: p, child: Text(p)))
                    .toList(),
                onChanged: (v) => setState(() => _priority = v!),
                decoration: const InputDecoration(
                  labelText: "Priority",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _submit,
                child: Text(widget.todo == null ? "Add Task" : "Update Task"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
