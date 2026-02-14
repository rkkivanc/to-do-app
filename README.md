# Todo App

A cross‑platform Flutter **to‑do list** application that lets you create, complete, and delete tasks. Data is stored locally using **Hive**, so tasks persist between app launches.

---

## Features

- ✅ Create new tasks with a dialog input  
- ✅ Mark tasks as completed  
- ✅ Swipe to delete tasks (Slidable)  
- ✅ Local persistence with Hive  
- ✅ Clean Material UI  

---

## Tech Stack

- **Flutter** (Material)
- **Dart**
- **Hive** + **hive_flutter** for local storage
- **flutter_slidable** for swipe actions

---

## Project Structure

```
lib/
  main.dart
  constants.dart
  data/
    database.dart
  Pages/
    home_page.dart
  utilities/
    new_task_dialog_box.dart
    delete_all_tasks_dialog_box.dart
    to_do_list_tile.dart
```

---

## How It Works

### App Entry (`main.dart`)
- Initializes Hive
- Opens a Hive box (e.g. `toDoBox`)
- Launches the app with a Material theme

### Home Page (`Pages/home_page.dart`)
- Displays tasks from Hive
- Floating action button opens **New Task** dialog
- List items use a custom tile widget

### Database Layer (`data/database.dart`)
- `createInitialData()` provides default tasks on first run  
- `loadData()` reads tasks from Hive  
- `updateDataBase()` saves updates  

### UI Utilities (`utilities/`)
- `new_task_dialog_box.dart`: input dialog for new tasks  
- `delete_all_tasks_dialog_box.dart`: optional bulk delete confirmation  
- `to_do_list_tile.dart`: task tile with checkbox + Slidable delete  

---

## Setup & Run

### 1) Install dependencies
```sh
flutter pub get
```

### 2) Run the app
```sh
flutter run
```

---

## Notes

- Tasks are stored locally in Hive under a key like `"TODOLIST"`.
- If the box is empty, default data is created on the first launch.
- UI spacing and color constants are defined in `constants.dart`.

---

## Possible Enhancements

- Task categories/tags
- Due dates & reminders
- Search and filter
- Reorderable list
- Dark mode

---

## License

This project is for learning and personal use. You can adapt it as needed.