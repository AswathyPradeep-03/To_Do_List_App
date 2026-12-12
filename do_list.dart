import 'package:flutter/material.dart';

void main() {
  runApp(const TodoApp());
}

// Task Model
class Todo {
  final String title;
  bool done;

  Todo(this.title, {this.done = false});
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
      home: const TodoHomePage(),
    );
  }
}

class TodoHomePage extends StatefulWidget {
  const TodoHomePage({super.key});

  @override
  State<TodoHomePage> createState() => _TodoHomePageState();
}

class _TodoHomePageState extends State<TodoHomePage> {
  final TextEditingController controller = TextEditingController();

  final List<Todo> todos = [];

  // Remaining task count
  int get remaining => todos.where((task) => !task.done).length;

  // Add Task
  void addTask() {
    final text = controller.text.trim();

    if (text.isEmpty) return;

    setState(() {
      todos.add(Todo(text));
      controller.clear();
    });
  }

  // Complete Task
  void toggleTask(Todo task, bool value) {
    setState(() {
      task.done = value;
    });
  }

  // Delete Task
  void deleteTask(Todo task) {
    setState(() {
      todos.remove(task);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Task deleted successfully!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F2FF),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F2FF),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'My Tasks',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(
              '$remaining tasks remaining',
              style: const TextStyle(fontSize: 12, color: Colors.deepPurple),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: Colors.deepPurple.shade100,
              child: const Icon(Icons.check_circle, color: Colors.deepPurple),
            ),
          ),
        ],
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Section
              const Text(
                'Stay Productive!',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF30234F),
                ),
              ),

              const SizedBox(height: 5),

              const Text(
                'Organize your day, one task at a time.',
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),

              const SizedBox(height: 22),

              // Add Task Field
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withOpacity(0.06),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.edit_note,
                      color: Colors.deepPurple,
                      size: 28,
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: TextField(
                        controller: controller,
                        onSubmitted: (_) => addTask(),
                        decoration: const InputDecoration(
                          hintText: 'Add a new task...',
                          border: InputBorder.none,
                        ),
                      ),
                    ),

                    IconButton(
                      onPressed: addTask,
                      icon: const Icon(
                        Icons.add_circle,
                        color: Colors.deepPurple,
                        size: 32,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // Task Heading
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Your Tasks',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                  ),

                  Text(
                    '${todos.length} total',
                    style: const TextStyle(
                      color: Colors.deepPurple,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Task List
              Expanded(
                child: todos.isEmpty
                    // Empty State
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.checklist_rounded,
                              size: 85,
                              color: Colors.deepPurple.shade200,
                            ),
                            const SizedBox(height: 15),
                            const Text(
                              'Nothing to do yet!',
                              style: TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 6),
                            const Text(
                              'Add your first task to get started.',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    // ListView Builder
                    : ListView.builder(
                        itemCount: todos.length,

                        itemBuilder: (context, index) {
                          final task = todos[index];

                          return Dismissible(
                            key: ObjectKey(task),
                            direction: DismissDirection.endToStart,

                            background: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.only(right: 20),
                              alignment: Alignment.centerRight,
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const Icon(
                                Icons.delete,
                                color: Colors.white,
                                size: 28,
                              ),
                            ),

                            onDismissed: (_) {
                              deleteTask(task);
                            },

                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.04),
                                    blurRadius: 8,
                                  ),
                                ],
                              ),

                              child: CheckboxListTile(
                                value: task.done,

                                activeColor: Colors.deepPurple,

                                onChanged: (value) {
                                  toggleTask(task, value ?? false);
                                },

                                title: Text(
                                  task.title,
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    decoration: task.done
                                        ? TextDecoration.lineThrough
                                        : TextDecoration.none,
                                    color: task.done
                                        ? Colors.grey
                                        : Colors.black87,
                                  ),
                                ),

                                secondary: Icon(
                                  task.done
                                      ? Icons.check_circle
                                      : Icons.radio_button_unchecked,
                                  color: Colors.deepPurple,
                                ),

                                controlAffinity:
                                    ListTileControlAffinity.leading,

                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 5,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
              ),

              // Footer
              const Center(
                child: Text(
                  'Made with Flutter ♥',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
