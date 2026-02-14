import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:todo_app/data/database.dart';
import 'package:todo_app/utilities/delete_all_tasks_dialog_box.dart';
import 'package:todo_app/utilities/new_task_dialog_box.dart';
import 'package:todo_app/utilities/to_do_list_tile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final _toDoBox = Hive.box("toDoBox");
  ToDoDatabase db = ToDoDatabase();

  @override
  void initState() {
    if(_toDoBox.get("TODOLIST") == null) {
      db.createInitialData();
    } else {
      db.loadData();
    }

    super.initState();
  }


  final _controller = TextEditingController();

  void checkboxChanged(int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateDataBase();
  }

  void saveNewTask() {
    setState(() {
      db.toDoList.add([_controller.text, false]);
      _controller.clear();
    });
    Navigator.of(context).pop();
    db.updateDataBase();
  }

  void deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateDataBase();
  }

  @override
  Widget build(BuildContext context) {

    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;
    
    return Scaffold(

      appBar: AppBar(
        title: const Text('My To Do List'), 
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => DeleteAllTasksDialogBox(
                  screenHeight: screenHeight,
                  screenWidth: screenWidth,
                ),
              );
            },
            icon: const Icon(Icons.delete),
          ),
        ],
        ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {

          showDialog(
            context: context,
            builder: (context) => NewTaskDialogBox(
              controller: _controller,
              onSave: saveNewTask,
              onCancel: () => Navigator.of(context).pop(),

              screenHeight: screenHeight, 
              screenWidth: screenWidth,
            ),
          );
        },
        backgroundColor: Theme.of(context).colorScheme.primary,
        shape: OvalBorder(), 
        child: const Icon(Icons.add),
      ),

      body: ListView.builder(
        itemCount: db.toDoList.length,
        itemBuilder: (context, index) {
          return ToDoListTile(
            taskName: db.toDoList[index][0],
            taskCompleted: db.toDoList[index][1],
            onChanged: (value) => checkboxChanged(index),
            deleteTask: (context) => deleteTask(index),
          );
        },
      ),
    );
  }
}
