import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task/model/todo_model.dart';
import 'package:task/view model/theme_viewmodel.dart';
import 'package:task/view model/todo_viewmodel.dart';

class ActiveTaskScreen extends StatelessWidget {
  ActiveTaskScreen({super.key});

  final TextEditingController titleController =
      TextEditingController();

  final TextEditingController descController =
      TextEditingController();

  void _showAddTaskDialog(BuildContext context) {
    final vm =
        Provider.of<TodoViewmodel>(context, listen: false);

    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Add New Task"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  hintText: "Task Title",
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: "Task Description",
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () {
                if (titleController.text
                    .trim()
                    .isNotEmpty) {
                  vm.addTask(
                    titleController.text.trim(),
                    descController.text.trim(),
                  );

                  titleController.clear();
                  descController.clear();

                  Navigator.pop(context);
                }
              },
              child: const Text("Add"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final vm = Provider.of<TodoViewmodel>(context);
    final themeVm =
        Provider.of<ThemeViewmodel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Active Tasks"),
        centerTitle: true,
        actions: [
          Switch(
            value: themeVm.isDark,
            onChanged: (value) {
              themeVm.toggleTheme(value);
            },
          ),
        ],
      ),

      floatingActionButton:
          FloatingActionButton(
        onPressed: () =>
            _showAddTaskDialog(context),
        child: const Icon(Icons.add),
      ),

      body: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              "${vm.activeTodos.length} Pending Tasks",
              style: TextStyle(
                fontSize: 18,
                color: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.color,
              ),
            ),

            const SizedBox(height: 18),

            Expanded(
              child: vm.activeTodos.isEmpty
                  ? const Center(
                      child:
                          Text("No Active Tasks"),
                    )
                  : ListView.builder(
                      itemCount:
                          vm.activeTodos.length,
                      itemBuilder:
                          (context, index) {
                        TodoModel task =
                            vm.activeTodos[index];

                        return Container(
                          margin:
                              const EdgeInsets.only(
                            bottom: 14,
                          ),
                          padding:
                              const EdgeInsets.all(
                            14,
                          ),
                          decoration:
                              BoxDecoration(
                            color: Theme.of(
                                            context)
                                        .brightness ==
                                    Brightness.dark
                                ? const Color(
                                    0xFF1E1E1E)
                                : Colors
                                    .indigo
                                    .shade100,
                            borderRadius:
                                BorderRadius
                                    .circular(
                              18,
                            ),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                onPressed: () {
                                  vm.toggleTask(
                                      task);
                                },
                                icon: const Icon(
                                  Icons.check_circle,
                                  color: Colors.green,
                                ),
                              ),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment
                                          .start,
                                  children: [
                                    Text(
                                      task.title,
                                      style:
                                          TextStyle(
                                        fontSize:
                                            18,
                                        fontWeight:
                                            FontWeight
                                                .bold,
                                        color: Theme.of(
                                                context)
                                            .textTheme
                                            .bodyLarge
                                            ?.color,
                                      ),
                                    ),

                                    const SizedBox(
                                        height:
                                            6),

                                    Text(
                                      task.description,
                                      style:
                                          TextStyle(
                                        color: Theme.of(
                                                context)
                                            .textTheme
                                            .bodyMedium
                                            ?.color,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              IconButton(
                                onPressed: () {
                                  vm.deleteTask(
                                      task);
                                },
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}