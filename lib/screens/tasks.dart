import 'package:flutter/material.dart';
import 'package:dio/dio.dart';


class Tasks extends StatefulWidget {
  const Tasks({super.key});

  @override
  State<Tasks> createState() => _TasksState();
}

class _TasksState extends State<Tasks> {
  final Dio dio = Dio();

  late Future<List<Task>> futureAllTasks;
  late Future<List<Task>> futurePendingTasks;
  late Future<List<Task>> futureCompletedTasks;

  final _taskNameController = TextEditingController();
  final _priorityController = TextEditingController();
  final _remarksController = TextEditingController();
  final _dueDateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    futureAllTasks = fetchAllTasks();
    futurePendingTasks = fetchPendingTasks();
    futureCompletedTasks = fetchCompletedTasks();
  }

  Future<List<Task>> fetchAllTasks() async {
    try {
      final response = await dio.get(
        'https://dasbackendapi.meridahr.com/api/ParticularUserTaskss/MTM25E1035',
      );
      if (response.statusCode == 200) {
        final List data = response.data['all_tasks'] ?? [];
        return data.map((json) => Task.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load all tasks');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<Task>> fetchPendingTasks() async {
    try {
      final response = await dio.get(
        'https://dasbackendapi.meridahr.com/api/PendingProjects/pending/MTM25E1035/',
      );
      if (response.statusCode == 200) {
        final List data = response.data['all_tasks'] ?? [];
        return data.map((json) => Task.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load pending tasks');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<Task>> fetchCompletedTasks() async {
    try {
      final response = await dio.get(
        'https://dasbackendapi.meridahr.com/api/PendingProjects/completed/MTM25E1035/',
      );
      if (response.statusCode == 200) {
        final List data = response.data['all_tasks'] ?? [];
        return data.map((json) => Task.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load completed tasks');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Tasks'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'All Tasks'),
              Tab(text: 'Pending'),
              Tab(text: 'Completed'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            buildFutureTaskView(futureAllTasks),
            buildFutureTaskView(futurePendingTasks),
            buildFutureTaskView(futureCompletedTasks),
          ],
        ),
        floatingActionButton: Builder(
          builder: (rootContext) => FloatingActionButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.white,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (context) {
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.of(context).viewInsets.bottom,
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "Add Task",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _taskNameController,
                            decoration: const InputDecoration(
                              labelText: 'Task Name',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _priorityController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                              labelText: 'Priority',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _remarksController,
                            decoration: const InputDecoration(
                              labelText: 'Remarks',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _dueDateController,
                            readOnly: true,
                            onTap: () async {
                              final DateTime? pickedDate = await showDatePicker(
                                context: context,
                                initialDate: DateTime.now(),
                                firstDate: DateTime(2000),
                                lastDate: DateTime(2100),
                              );
                              if (pickedDate != null) {
                                final TimeOfDay? pickedTime =
                                    await showTimePicker(
                                  context: context,
                                  initialTime: TimeOfDay.now(),
                                );
                                if (pickedTime != null) {
                                  final formattedDate =
                                      "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                                  final formattedTime =
                                      "${pickedTime.hour.toString().padLeft(2, '0')}:${pickedTime.minute.toString().padLeft(2, '0')}";
                                  _dueDateController.text =
                                      "${formattedDate}T${formattedTime}";
                                }
                              }
                            },
                            decoration: const InputDecoration(
                              labelText: 'Due Date (YYYY-MM-DDTHH:MM)',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () async {
                              final taskName = _taskNameController.text.trim();
                              final priority = _priorityController.text.trim();
                              final remarks = _remarksController.text.trim();
                              final dueDate = _dueDateController.text.trim();

                              if (taskName.isEmpty ||
                                  priority.isEmpty ||
                                  dueDate.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text(
                                          "Please fill all required fields")),
                                );
                                return;
                              }

                              final body = {
                                "task_name": taskName,
                                "priority": priority,
                                "remarks": remarks,
                                "due_date": dueDate,
                                "created_by": "MTM25E1035"
                              };

                              try {
                                final response = await dio.post(
                                  'https://dasbackendapi.meridahr.com/api2/ProjectCreationByEmployee/MTM25E1035/',
                                  data: body,
                                  options: Options(
                                    headers: {
                                      "Content-Type": "application/json"
                                    },
                                  ),
                                );

                                if (response.statusCode == 200 ||
                                    response.statusCode == 201) {
                                  _taskNameController.clear();
                                  _priorityController.clear();
                                  _remarksController.clear();
                                  _dueDateController.clear();

                                  Navigator.pop(context);

                                  ScaffoldMessenger.of(rootContext)
                                      .showSnackBar(
                                    const SnackBar(
                                        content:
                                            Text("✅ Task created successfully")),
                                  );

                                  setState(() {
                                    futureAllTasks = fetchAllTasks();
                                    futurePendingTasks = fetchPendingTasks();
                                    futureCompletedTasks = fetchCompletedTasks();
                                  });
                                } else {
                                  ScaffoldMessenger.of(rootContext).showSnackBar(
                                    SnackBar(
                                        content: Text(
                                            "Failed: ${response.statusCode}")),
                                  );
                                }
                              } catch (e) {
                                ScaffoldMessenger.of(rootContext).showSnackBar(
                                  SnackBar(content: Text("Error: $e")),
                                );
                              }
                            },
                            child: const Text('Add Task'),
                          )
                        ],
                      ),
                    ),
                  );
                },
              );
            },
            child: const Icon(Icons.add),
          ),
        ),
      ),
    );
  }

  Widget buildFutureTaskView(Future<List<Task>> future) {
    return FutureBuilder<List<Task>>(
      future: future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text('No tasks found'));
        }

        return TaskListWidget(tasks: snapshot.data!);
      },
    );
  }
}

// Reusable task list with bottom sheet on tap
class TaskListWidget extends StatelessWidget {
  final List<Task> tasks;
  const TaskListWidget({super.key, required this.tasks});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: tasks.length,    
      itemBuilder: (context, index) {
        final t = tasks[index];
        return Card(
          child: ListTile(
            title: Text(t.taskName?.taskName ?? 'Unnamed Task'),
            subtitle: Text('Status: ${t.status ?? "-"}'),
            onTap: () {
              showModalBottomSheet(
                context: context,
                backgroundColor: Colors.white,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (_) => Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: Container(
                          height: 5,
                          width: 50,
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      ),
                      detailRow('Project Name', t.taskName?.taskName ?? '-'),
                      detailRow('Created Date', t.taskName?.createdDate ?? '-'),
                      detailRow('Created By', 'MTM25E1035'),
                      detailRow('Due Date', t.taskName?.dueDate ?? '-'),
                      detailRow(
                          'Completed Date', t.taskName?.completedDate ?? '-'),
                      detailRow('Remarks', t.taskName?.remarks ?? '-'),
                      detailRow('Status', t.status ?? '-'),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

// Reusable row for bottom sheet details
Widget detailRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 6),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 140,
          child: Text(
            "$label:",
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(child: Text(value)),
      ],
    ),
  );
}

// Models
class Task {
  final int? id;
  final String? status;
  final TaskName? taskName;

  Task({this.id, this.status, this.taskName});

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      status: json['status'],
      taskName: json['task_name'] != null
          ? TaskName.fromJson(json['task_name'])
          : null,
    );
  }
}

class TaskName {
  final String? taskName;
  final int? priority;
  final String? dueDate;
  final String? remarks;
  final String? createdDate;
  final String? completedDate;

  TaskName({
    this.taskName,
    this.priority,
    this.dueDate,
    this.remarks,
    this.createdDate,
    this.completedDate,
  });

  factory TaskName.fromJson(Map<String, dynamic> json) {
    return TaskName(
      taskName: json['task_name'],
      priority: json['priority'],
      dueDate: json['due_date'],
      remarks: json['remarks'],
      createdDate: json['created_date'],
      completedDate: json['completed_date'],
    );
  }
}
