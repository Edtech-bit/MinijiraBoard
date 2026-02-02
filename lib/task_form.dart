import 'package:flutter/material.dart';
import 'models/task_model.dart';

class TaskForm extends StatefulWidget {
  final Task? task;  // This determines if this form will be editing a task or creating a new one
  final Function(Task) onSave; 

  const TaskForm({
    super.key,
    this.task,
    required this.onSave
  });

  @override
  State<TaskForm> createState() => _TaskFormState();
}

class _TaskFormState extends State<TaskForm> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _titleController;
  late TextEditingController _descriptionController;
  late String _priority;
  late String _status;
  final int maxCharacters = 120;

  @override
  void initState() {
    super.initState();
     // Initializing the controllers of the textfields
     // And setting the default values of dropdowns
    _titleController = TextEditingController(text: widget.task?.title ?? '');
    _descriptionController = TextEditingController(text: widget.task?.description ?? '');
    _priority = widget.task?.priority ?? 'Low';
    _status = widget.task?.status ?? 'To Do';
    _descriptionController.addListener(() { setState(() {}); });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  int get currentLength => _descriptionController.text.length;

  ({Color color, String status}) get counterInfo { // Calculate counter color and status based on the characters count
    if (currentLength <= 40) { return (color: Colors.green, status: 'Safe'); } 
    else if (currentLength <= 80) { return (color: Colors.orange, status: 'Warning'); } 
    else { return (color: Colors.red, status: 'Danger'); }
  }

  bool get canSave => currentLength <= maxCharacters;

  void _save() { // Function to save the task after validation, then going back to the home page
    if (_formKey.currentState!.validate()) {
      final task = Task(
        id: widget.task?.id ?? DateTime.now().toString(),
        title: _titleController.text,
        description: _descriptionController.text,
        priority: _priority,
        status: _status,
      );
      widget.onSave(task);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) { 
    final counter = counterInfo;

    return Scaffold( // Main Body of the form
      appBar: AppBar( title: Text(widget.task == null ? 'Add Task' : 'Edit Task') ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text('Title:'), // Title field
              const SizedBox(height: 8),
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration( border: OutlineInputBorder() ),
                validator: (value) {
                  if (value == null || value.isEmpty) { return 'Please enter a title'; }
                  return null;
                }
              ),

              const SizedBox(height: 16),


              const Text('Description:'), // Description field
              const SizedBox(height: 8),
              TextFormField(
                controller: _descriptionController,
                decoration: const InputDecoration( border: OutlineInputBorder() ),
                maxLines: 4,
                validator: (value) {
                  if (value == null || value.isEmpty) { return 'Please enter a description'; }
                  return null;
                }
              ),

              const SizedBox(height: 8),


              
              Text( // Current character count with color-changing effect based on length (counterInfo)
                'Characters: $currentLength / $maxCharacters',
                style: TextStyle( color: counter.color, fontWeight: FontWeight.bold ) ),
              const SizedBox(height: 4),
              Text( // Safe/Warning/Danger indicator
                'Status: ${counter.status}',
                style: TextStyle( color: counter.color ) ),

              const SizedBox(height: 16),


              const Text('Priority:'), // Priority dropdown
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _priority,
                decoration: const InputDecoration( border: OutlineInputBorder() ),
                items: ['Low', 'Medium', 'High']
                    .map((priority) => DropdownMenuItem(value: priority, child: Text(priority))).toList(),
                onChanged: (value) {
                  setState(() { _priority = value!; });
                }
              ),

              const SizedBox(height: 16),


              const Text('Status:'), // Status dropdown
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: _status,
                decoration: const InputDecoration( border: OutlineInputBorder() ),
                items: ['To Do', 'In Progress', 'Done']
                    .map((status) => DropdownMenuItem(value: status, child: Text(status))).toList(),
                onChanged: (value) {
                  setState(() { _status = value!; });
                }
              ),

              const SizedBox(height: 24),


              Padding(
                padding: const EdgeInsets.only(top: 34),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: OutlinedButton( // Cancel and Save/Update Buttons
                        onPressed: () => Navigator.pop(context),
                        style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                        child: const Text('Cancel')
                      )
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      child: OutlinedButton(
                        onPressed: canSave ? _save : null,
                        style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 16)),
                        child: Text(widget.task == null ? 'Save' : 'Update')
                      )
                    )
                  ]
                )
              )
            ]
          )
        )
      )
    );
  }
}