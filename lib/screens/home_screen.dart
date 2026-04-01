import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/prefs_service.dart';
import '../widgets/task_tile.dart';
import '../widgets/empty_widget.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    tasks = await PrefsService.load();
    setState(() {});
  }

  void saveData() {
    PrefsService.save(tasks);
  }

  void addTask(String title) {
    setState(() {
      tasks.add(Task(title: title));
    });
    saveData();
  }

  void deleteTask(int index) {
    setState(() {
      tasks.removeAt(index);
    });
    saveData();
  }

  void toggleTask(int index, bool? value) {
    setState(() {
      tasks[index].isDone = value!;
    });
    saveData();
  }

  void editTask(int index, String newTitle) {
    setState(() {
      tasks[index].title = newTitle;
    });
    saveData();
  }

  void showAddDialog() {
    TextEditingController controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Task"),
        content: TextField(controller: controller),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              addTask(controller.text);
              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void showEditDialog(int index) {
    TextEditingController controller =
        TextEditingController(text: tasks[index].title);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Task"),
        content: TextField(controller: controller),
        actions: [
          ElevatedButton(
            onPressed: () {
              editTask(index, controller.text);
              Navigator.pop(context);
            },
            child: const Text("Update"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Advanced To-Do")),
      body: tasks.isEmpty
          ? EmptyWidget()
          : ListView.builder(
              itemCount: tasks.length,
              itemBuilder: (context, index) {
                return TaskTile(
                  task: tasks[index],
                  onToggle: (val) => toggleTask(index, val),
                  onDelete: () => deleteTask(index),
                  onEdit: () => showEditDialog(index),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}