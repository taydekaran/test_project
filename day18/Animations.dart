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

/* ================= APP ================= */

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        scaffoldBackgroundColor: Colors.grey.shade100,
      ),
      home: const TodoScreen(),
    );
  }
}

/* ================= MODEL ================= */

class Todo {
  final String id;
  final String title;
  bool isDone;

  Todo({
    required this.id,
    required this.title,
    this.isDone = false,
  });
}

/* ================= PROVIDER ================= */

class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  void addTask(String title) {
    _todos.add(
      Todo(
        id: DateTime.now().toString(),
        title: title,
      ),
    );
    notifyListeners();
  }

  void toggleTask(String id) {
    final index = _todos.indexWhere((t) => t.id == id);
    _todos[index].isDone = !_todos[index].isDone;
    notifyListeners();
  }

  void deleteTask(String id) {
    _todos.removeWhere((t) => t.id == id);
    notifyListeners();
  }
}

/* ================= UI ================= */

class TodoScreen extends StatelessWidget {
  const TodoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TodoProvider>(context);
    final controller = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Todo App"),
        centerTitle: true,
      ),
      body: provider.todos.isEmpty
          ? const EmptyState()
          : ListView.builder(
        itemCount: provider.todos.length,
        itemBuilder: (context, index) {
          final task = provider.todos[index];
          return Dismissible(
            key: ValueKey(task.id),
            direction: DismissDirection.endToStart,
            background: Container(
              margin:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              padding: const EdgeInsets.only(right: 20),
              alignment: Alignment.centerRight,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (_) {
              provider.deleteTask(task.id);
            },
            child: TodoTile(task: task),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              title: const Text("Add Task"),
              content: TextField(
                controller: controller,
                decoration:
                const InputDecoration(hintText: "Enter task name"),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    if (controller.text.isNotEmpty) {
                      provider.addTask(controller.text);
                    }
                    controller.clear();
                    Navigator.pop(context);
                  },
                  child: const Text("ADD"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/* ================= TODO TILE ================= */

class TodoTile extends StatelessWidget {
  final Todo task;
  const TodoTile({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<TodoProvider>(context, listen: false);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: task.isDone ? Colors.green.shade50 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 4,
          ),
        ],
      ),
      child: Row(
        children: [
          Checkbox(
            value: task.isDone,
            onChanged: (_) {
              provider.toggleTask(task.id);
            },
          ),
          Expanded(
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: task.isDone ? 0.5 : 1.0,
              child: Text(
                task.title,
                style: TextStyle(
                  fontSize: 16,
                  decoration:
                  task.isDone ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= EMPTY STATE ================= */

class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(Icons.inbox, size: 80, color: Colors.grey),
          SizedBox(height: 10),
          Text(
            "No tasks yet",
            style: TextStyle(fontSize: 18, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
