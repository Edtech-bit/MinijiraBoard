import 'package:flutter/material.dart';
import 'models/task_model.dart';
import 'task_form.dart';
import 'widgets/stat_box.dart';
import 'widgets/task_card.dart';

class TaskBoard extends StatefulWidget {
  const TaskBoard({super.key});

  @override
  State<TaskBoard> createState() => _TaskBoardState();
}

class _TaskBoardState extends State<TaskBoard> {
  List<Task> tasks = [ // The 6 sample tasks
    Task(
      id: '1',
      title: 'Fix login bug',
      description: 'Users cannot login on mobile devices. Need to check authentication flow.',
      priority: 'High',
      status: 'To Do',
    ),
    Task(
      id: '2',
      title: 'Update UI spacing',
      description: 'Align header containers evenly across all screens.',
      priority: 'Medium',
      status: 'In Progress',
    ),
    Task(
      id: '3',
      title: 'Add search feature',
      description: 'Implement search functionality in the task list.',
      priority: 'Low',
      status: 'To Do',
    ),
    Task(
      id: '4',
      title: 'Write documentation',
      description: 'Create user guide for the new features.',
      priority: 'Medium',
      status: 'In Progress',
    ),
    Task(
      id: '5',
      title: 'Deploy to production',
      description: 'Deploy the latest version to production server.',
      priority: 'High',
      status: 'Done',
    ),
    Task(
      id: '6',
      title: 'Code review',
      description: 'Review pull requests from team members.',
      priority: 'Low',
      status: 'To Do',
    ),
  ];

  // Configuring the filter at start up.
  // In the Stat Box, it shows how many 'to do' tasks, 'in progress' tasks, 
  // and 'done' tasks. Also calculated the total tasks and tasks completed
  String actFilter = 'All'; 
  int get todoCount => tasks.where((task) => task.status == 'To Do').length;
  int get inprogressCount => tasks.where((task) => task.status == 'In Progress').length;
  int get doneCount => tasks.where((task) => task.status == 'Done').length;
  int get totalTasks => tasks.length;
  int get remainingTasks => todoCount + inprogressCount;

  List<Task> get filteredTasks { // Fetching the tasks based on the filter (which is 'All' at default)
    if (actFilter == 'All') {
      return tasks;
    } else if (actFilter == 'High Priority') {
      return tasks.where((task) => task.priority == 'High').toList();
    } else if (actFilter == 'Done') {
      return tasks.where((task) => task.status == 'Done').toList();
    }
    return tasks;
  }

  // Tasks related functions (add, update, delete)
  void addtask(Task task) {
    setState(() { tasks.add(task); });
  }
  void updateTask(Task updatedTask) {
    setState(() {
      int index = tasks.indexWhere((task) => task.id == updatedTask.id);
      if (index != -1) { tasks[index] = updatedTask; }
    });
  }
  void deleteTask(String id) {
    setState(() { tasks.removeWhere((task) => task.id == id); });
  }

// Function to go the Task Form (either for editing an existing task or adding a new one)
  void openTaskForm({Task? task}) async { 
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TaskForm( task: task, onSave: task == null ? addtask : updateTask ))
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('MiniJira Board'), centerTitle: true
      ),
      body: ListView( // Main Body of app
        padding: const EdgeInsets.all(16.0),
        children: [ // Stat Box Row. The boxes are designed in the stat_box.dart, the bg color diifers here 
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: 
            [
              StatBox( label: 'To Do', count: todoCount, color: const Color.fromARGB(255, 185, 185, 185) ),

              const SizedBox(width: 8),

              StatBox( label: 'In Progress', count: inprogressCount, color: Colors.blueGrey ),

              const SizedBox(width: 8),

              StatBox( label: 'Done', count: doneCount, color: Colors.blueAccent )
            ]
          ),

          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration( border: Border.all(color: Colors.grey), borderRadius: BorderRadius.circular(4.0)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: 
              [
                Text('Total: $totalTasks'),
                Text('Done: $doneCount'),
                Text('Remaining: $remainingTasks')
              ]
            )
          ),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              children: // Filter Options
              [
                const Text('Filters: '),
                const SizedBox(width: 8), buildFilterButton('All'),
                const SizedBox(width: 8), buildFilterButton('High Priority'),
                const SizedBox(width: 8), buildFilterButton('Done')
              ]
            )
          ),

          const SizedBox(height: 16),

          ...filteredTasks.map((task) // Fetching the tasks in a card design-style, which the design was configured in the task_card.dart
          {
            return TaskCard( 
              task: task,
              onEdit: () => openTaskForm(task: task),
              onDelete: () => deleteTask(task.id)
            );
          }).toList(),
        ]
      ),
      floatingActionButton: Padding( // Button to add new empty task
        padding: const EdgeInsets.all(15.0),
        child: FloatingActionButton( onPressed: () => openTaskForm(), child: const Icon(Icons.add) )
      )
    );
  }

  Widget buildFilterButton(String filter) { // QOL to show which filter option you are in
    bool isSelected = actFilter == filter;
    return OutlinedButton(
      onPressed: () {setState(() { actFilter = filter; });},
      style: OutlinedButton.styleFrom(
        backgroundColor: isSelected ? Colors.blue : Colors.white,
        foregroundColor: isSelected ? Colors.white : Colors.black
      ),
      child: Text(filter)
    );
  }
}