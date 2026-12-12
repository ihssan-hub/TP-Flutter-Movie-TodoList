import 'package:flutter/material.dart';
import '../models/task.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final List<TaskItem> _tasks = [
    TaskItem(
      id: '1',
      title: 'Organiser une soirée cinéma Disney',
      description: 'Inviter les amis et préparer le pop-corn.',
      createdAt: DateTime.now(),
    ),
    TaskItem(
      id: '2',
      title: 'Acheter les billets pour le nouveau film',
      description: 'Vérifier les horaires des séances au cinéma.',
      createdAt: DateTime.now(),
      isCompleted: true,
    ),
    TaskItem(
      id: '3',
      title: 'Finir le projet Flutter',
      description: 'Terminer l\'intégration de la liste de tâches et des films.',
      createdAt: DateTime.now(),
    ),
  ];

  int _selectedFilterIndex = 0; // 0: Toutes, 1: À faire, 2: Terminées

  void _toggleTask(TaskItem task) {
    setState(() {
      task.isCompleted = !task.isCompleted;
    });
  }

  void _deleteTask(TaskItem task) {
    final taskIndex = _tasks.indexOf(task);
    setState(() {
      _tasks.remove(task);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Tâche "${task.title}" supprimée'),
        duration: const Duration(seconds: 4),
        action: SnackBarAction(
          label: 'Annuler',
          textColor: Colors.amber,
          onPressed: () {
            setState(() {
              if (taskIndex >= 0 && taskIndex <= _tasks.length) {
                _tasks.insert(taskIndex, task);
              } else {
                _tasks.add(task);
              }
            });
          },
        ),
      ),
    );
  }

  void _confirmDeleteTask(TaskItem task) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1E2638),
          title: const Text('Supprimer la tâche ?', style: TextStyle(color: Colors.white)),
          content: Text(
            'Voulez-vous vraiment supprimer "${task.title}" ?',
            style: const TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: () {
                Navigator.pop(context);
                _deleteTask(task);
              },
              child: const Text('Supprimer', style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void _showAddTaskDialog() {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    String? titleError;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFF1E2638),
              title: const Text('Nouvelle Tâche', style: TextStyle(color: Colors.white)),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        labelText: 'Titre de la tâche *',
                        labelStyle: const TextStyle(color: Colors.grey),
                        errorText: titleError,
                      ),
                      onChanged: (val) {
                        if (titleError != null && val.trim().isNotEmpty) {
                          setDialogState(() {
                            titleError = null;
                          });
                        }
                      },
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: descController,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Description (optionnelle)',
                        labelStyle: TextStyle(color: Colors.grey),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Annuler', style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF0063E5)),
                  onPressed: () {
                    final title = titleController.text.trim();
                    if (title.isEmpty) {
                      setDialogState(() {
                        titleError = 'Le titre ne peut pas être vide';
                      });
                    } else {
                      setState(() {
                        _tasks.add(
                          TaskItem(
                            id: DateTime.now().millisecondsSinceEpoch.toString(),
                            title: title,
                            description: descController.text.trim(),
                            createdAt: DateTime.now(),
                          ),
                        );
                      });
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('Ajouter', style: TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      },
    ).then((_) {
      titleController.dispose();
      descController.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    List<TaskItem> filteredTasks = _tasks;
    if (_selectedFilterIndex == 1) {
      filteredTasks = _tasks.where((t) => !t.isCompleted).toList();
    } else if (_selectedFilterIndex == 2) {
      filteredTasks = _tasks.where((t) => t.isCompleted).toList();
    }

    final completedCount = _tasks.where((t) => t.isCompleted).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste de Tâches (To-Do)'),
        backgroundColor: const Color(0xFF040714),
        foregroundColor: Colors.white,
      ),
      backgroundColor: const Color(0xFF141923),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF0063E5),
        foregroundColor: Colors.white,
        onPressed: _showAddTaskDialog,
        icon: const Icon(Icons.add_task),
        label: const Text('Nouvelle Tâche'),
      ),
      body: Column(
        children: [
          // Banner Stats
          Container(
            padding: const EdgeInsets.all(16),
            color: const Color(0xFF1E2638),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.check_circle_outline, color: Colors.amber, size: 28),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Mes Tâches',
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        Text(
                          '$completedCount / ${_tasks.length} tâches réalisées',
                          style: const TextStyle(color: Colors.grey, fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),
                CircularProgressIndicator(
                  value: _tasks.isEmpty ? 0 : completedCount / _tasks.length,
                  backgroundColor: Colors.white12,
                  color: Colors.amber,
                ),
              ],
            ),
          ),
          // Filter Tabs Bar
          Container(
            padding: const EdgeInsets.symmetric(vertical: 8),
            color: const Color(0xFF141923),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildFilterChip(0, 'Toutes (${_tasks.length})'),
                _buildFilterChip(1, 'À faire (${_tasks.length - completedCount})'),
                _buildFilterChip(2, 'Terminées ($completedCount)'),
              ],
            ),
          ),
          const Divider(height: 1, color: Colors.white10),
          // Task List
          Expanded(
            child: filteredTasks.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.task_alt, size: 60, color: Colors.grey),
                  const SizedBox(height: 12),
                  const Text(
                    'Aucune tâche dans cette liste !',
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Cliquez sur "Nouvelle Tâche" pour en ajouter une.',
                    style: TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredTasks.length,
              itemBuilder: (context, index) {
                final task = filteredTasks[index];

                return Dismissible(
                  key: Key(task.id),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    margin: const EdgeInsets.only(bottom: 10),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.delete, color: Colors.white, size: 28),
                  ),
                  onDismissed: (direction) {
                    _deleteTask(task);
                  },
                  child: Card(
                    color: const Color(0xFF1E2638),
                    margin: const EdgeInsets.only(bottom: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: task.isCompleted ? Colors.green : Colors.transparent,
                        width: 1.5,
                      ),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      leading: Checkbox(
                        value: task.isCompleted,
                        activeColor: Colors.green,
                        onChanged: (val) => _toggleTask(task),
                      ),
                      title: Text(
                        task.title,
                        style: TextStyle(
                          color: task.isCompleted ? Colors.grey : Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          decoration: task.isCompleted ? TextDecoration.lineThrough : null,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (task.description.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              task.description,
                              style: const TextStyle(color: Colors.white70, fontSize: 13),
                            ),
                          ],
                          const SizedBox(height: 4),
                          Text(
                            'Créée le : ${task.formattedDate}',
                            style: const TextStyle(color: Colors.grey, fontSize: 11),
                          ),
                        ],
                      ),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                        onPressed: () => _confirmDeleteTask(task),
                        tooltip: 'Supprimer',
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(int index, String label) {
    final isSelected = _selectedFilterIndex == index;
    return ChoiceChip(
      label: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
      selected: isSelected,
      selectedColor: const Color(0xFF0063E5),
      backgroundColor: const Color(0xFF1E2638),
      onSelected: (bool selected) {
        if (selected) {
          setState(() {
            _selectedFilterIndex = index;
          });
        }
      },
    );
  }
}
