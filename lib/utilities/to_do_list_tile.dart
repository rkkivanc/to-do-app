import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:todo_app/constants.dart';

class ToDoListTile extends StatelessWidget {

  final bool taskCompleted;
  final Function(bool?)? onChanged;
  final String taskName;
  final void Function(BuildContext)? deleteTask;

  const ToDoListTile({
    super.key,
    required this.taskCompleted,
    required this.onChanged,
    required this.taskName,
    required this.deleteTask,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(Paddings.paddingMedium, Paddings.paddingMedium, Paddings.paddingMedium, 0.0),
      child: Slidable(
        endActionPane: ActionPane(
          motion: StretchMotion(),
          extentRatio: 0.25,
          children: [
            SlidableAction(
              onPressed: deleteTask,
              icon: Icons.delete,
              backgroundColor: Colors.red,
              borderRadius: BorderRadius.only(
                topRight: Radius.circular(Paddings.paddingMedium),
                bottomRight: Radius.circular(Paddings.paddingMedium),
              ),
            ),
          ],
        ),
        child: Container(
          //width: double.infinity,
          padding: const EdgeInsets.all(Paddings.paddingMedium),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(Paddings.paddingMedium),
              bottomLeft: Radius.circular(Paddings.paddingMedium),
            ),
          ),
          child: Row(
            children: [
              Checkbox(
                value: taskCompleted,
                onChanged: onChanged,
                activeColor: Colors.black,
              ),
              Text(taskName, style: TextStyle(
                decoration: taskCompleted ? TextDecoration.lineThrough : TextDecoration.none,
                fontSize: Theme.of(context).textTheme.bodyMedium!.fontSize,
              )),
            ],
          ),
        ),
      ),
    );
  }
}
