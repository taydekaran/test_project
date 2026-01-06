import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'Todo.dart';

class TodoProvider extends ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  void addTodo(String title) {
    if (title.isEmpty) return;
    _todos.add(Todo(title));
    notifyListeners();
  }

  void removeTodo(int index) {
    _todos.removeAt(index);
    notifyListeners();
  }
}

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



class TodoScreen extends StatelessWidget {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Tasks"),
        centerTitle: true,
      ),

      // 🔹 Add Task Button
      floatingActionButton: FloatingActionButton.extended(
        icon: Icon(Icons.add),
        label: Text("Add Task"),
        onPressed: () => _showAddDialog(context),
      ),

      body: Column(
        children: [

          // 🔹 Task Counter
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Selector<TodoProvider, int>(
              selector: (_, provider) => provider.todos.length,
              builder: (_, count, __) {
                return Text(
                  "You have $count task(s)",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                );
              },
            ),
          ),

          // 🔹 Todo List
          Expanded(
            child: Consumer<TodoProvider>(
              builder: (_, provider, __) {
                if (provider.todos.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.task_alt,
                            size: 80, color: Colors.grey),
                        SizedBox(height: 10),
                        Text(
                          "No tasks yet!",
                          style: TextStyle(
                              fontSize: 18, color: Colors.grey),
                        ),
                        Text("Tap + to add a task"),
                      ],
                    ),
                  );
                }

                return ListView.builder(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  itemCount: provider.todos.length,
                  itemBuilder: (_, index) {
                    return Dismissible(
                      key: ValueKey(provider.todos[index].title),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        margin: EdgeInsets.symmetric(vertical: 6),
                        padding: EdgeInsets.only(right: 20),
                        alignment: Alignment.centerRight,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(Icons.delete, color: Colors.white),
                      ),
                      onDismissed: (_) {
                        final removedTask = provider.todos[index].title;

                        context.read<TodoProvider>().removeTodo(index);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Task deleted"),
                            action: SnackBarAction(
                              label: "UNDO",
                              onPressed: () {
                                context.read<TodoProvider>().addTodo(removedTask);
                              },
                            ),
                          ),
                        );
                      },
                      child: Card(
                        elevation: 2,
                        margin: EdgeInsets.symmetric(vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            child: Text('${index + 1}'),
                          ),
                          title: Text(provider.todos[index].title),
                          trailing: Icon(Icons.arrow_back_ios, size: 16),
                        ),
                      ),
                    );
                  },
                );

              },
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Add Task Dialog
  void _showAddDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("New Task"),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: "Enter task name",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        actions: [
          TextButton(
            child: Text("Cancel"),
            onPressed: () {
              controller.clear();
              Navigator.pop(context);
            },
          ),
          ElevatedButton(
            child: Text("Add"),
            onPressed: () {
              context.read<TodoProvider>().addTodo(controller.text);
              controller.clear();
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
