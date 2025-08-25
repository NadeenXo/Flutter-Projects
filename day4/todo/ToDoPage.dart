import 'package:flutter/material.dart';

import 'ToDoModel.dart';

class ToDoPage extends StatefulWidget {
  const ToDoPage({super.key});

  @override
  State<ToDoPage> createState() => _ToDoPageState();
}

class _ToDoPageState extends State<ToDoPage> {
  List<ToDoModel> tasks = [
    ToDoModel('Buy groceries', false),
    ToDoModel('Finish Flutter project', false),
    ToDoModel('Walk the dog', false),
  ];

  final TextEditingController taskController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _addTask() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        tasks.add(ToDoModel(taskController.text, false));
        taskController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              Padding(
                padding: EdgeInsets.only(left: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text("Today's tasks", style: TextStyle(fontSize: 28)),
                  ],
                ),
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: tasks.length,
                  itemBuilder: (context, i) {
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                      child: ListTile(
                        leading: Checkbox(
                          activeColor: Colors.blue,
                          value: tasks[i].completed,
                          onChanged: (bool? value) {
                            setState(() {
                              tasks[i].completed = value!;
                            });
                          },
                        ),
                        title: Text(tasks[i].task),
                        trailing: tasks[i].completed
                            ? Icon(Icons.task_alt, color: Colors.blue)
                            : Icon(Icons.circle_outlined, color: Colors.blue),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Form(
                        key: _formKey,
                        child: TextFormField(
                          controller: taskController,
                          validator: (value) {
                            if (value!.isEmpty) {
                              return "Task cannot be empty";
                            } else if (value.length < 3) {
                              return "Task must be at least 3 characters long";
                            }
                            return null;
                          },
                          decoration: InputDecoration(
                            hintText: "Enter new task",
                            labelText: "New Task",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.0),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    FloatingActionButton(
                      onPressed: _addTask,
                      child: Icon(Icons.add),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
