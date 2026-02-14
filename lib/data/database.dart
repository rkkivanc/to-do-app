import 'package:hive/hive.dart';

class ToDoDatabase {

  List toDoList = [];

  final _toDoBox = Hive.box("toDoBox");


  //first time ever opening the app, then create default data
  void createInitialData() {
    toDoList = [
      ["Make Tutorial", false],
      ["Do Exercise", false],
      ["Buy Groceries", false],
    ];
  }

  //load data from database
  void loadData() {
    toDoList = _toDoBox.get("TODOLIST");
  }

  //update database 
  void updateDataBase() {
    _toDoBox.put("TODOLIST", toDoList);
  }
}