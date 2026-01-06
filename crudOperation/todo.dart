import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Todo App/TodoProvider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TodoProvider(),
      child: MyApp(),
    ),
  );
}
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Todo App',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: TodoScreen(),
    );
  }
}

class Todo {
  String title;
  bool isCompleted;

  Todo({required this.title, this.isCompleted = false});
}
class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  // CREATE
  void addTodo(String title) {
    if (title.isEmpty) return;
    _todos.add(Todo(title: title));
    notifyListeners();
  }

  // UPDATE (Complete)
  void toggleStatus(int index) {
    _todos[index].isCompleted = !_todos[index].isCompleted;
    notifyListeners();
  }

  // UPDATE (Edit)
  void editTodo(int index, String newTitle) {
    if (newTitle.isEmpty) return;
    _todos[index].title = newTitle;
    notifyListeners();
  }

  // DELETE
  void removeTodo(int index) {
    _todos.removeAt(index);
    notifyListeners();
  }
}
class TodoScreen extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo App"),
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () => _addTaskDialog(context),
      ),

      body: Consumer<TodoProvider>(
        builder: (_, provider, __) {
          if (provider.todos.isEmpty) {
            return Center(
              child: Text(
                "No tasks yet!\nTap + to add",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            );
          }

          return ListView.builder(
            itemCount: provider.todos.length,
            itemBuilder: (_, index) {
              final todo = provider.todos[index];

              return Dismissible(
                key: ValueKey(todo.title),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 20),
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) {
                  context.read<TodoProvider>().removeTodo(index);
                },
                child: Card(
                  margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Checkbox(
                      value: todo.isCompleted,
                      onChanged: (_) {
                        context
                            .read<TodoProvider>()
                            .toggleStatus(index);
                      },
                    ),
                    title: Text(
                      todo.title,
                      style: TextStyle(
                        decoration: todo.isCompleted
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.edit),
                      onPressed: () => _editTaskDialog(
                          context, index, todo.title),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // ADD DIALOG
  void _addTaskDialog(BuildContext context) {
    controller.clear();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Add Task"),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(hintText: "Enter task"),
        ),
        actions: [
          TextButton(
            child: Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: Text("Add"),
            onPressed: () {
              context.read<TodoProvider>().addTodo(controller.text);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  // EDIT DIALOG
  void _editTaskDialog(
      BuildContext context, int index, String oldTitle) {
    controller.text = oldTitle;
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Edit Task"),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            child: Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: Text("Update"),
            onPressed: () {
              context
                  .read<TodoProvider>()
                  .editTodo(index, controller.text);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
