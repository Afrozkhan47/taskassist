import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../services/quote_service.dart';
import '../utils/app_colors.dart';
import '../widgets/task_card.dart';
import '../widgets/task_dialog.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _authService = AuthService();
  final FirestoreService _firestoreService = FirestoreService();
  final QuoteService _quoteService = QuoteService();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  
  late Future<Map<String, String>> _quoteFuture;

  @override
  void initState() {
    super.initState();
    _quoteFuture = _quoteService.getRandomQuote();
  }

  void _showTaskDialog({TaskModel? task}) {
    showDialog(
      context: context,
      builder: (context) => TaskDialog(
        task: task,
        onSave: (title, description, date) async {
          try {
            if (task == null) {
              await _firestoreService.addTask(
                TaskModel(
                  title: title,
                  description: description,
                  date: date,
                  status: 'pending',
                  userId: _auth.currentUser?.uid ?? '',
                ),
              );
              _showSnackBar('Task added successfully');
            } else {
              task.title = title;
              task.description = description;
              task.date = date;
              await _firestoreService.updateTask(task);
              _showSnackBar('Task updated successfully');
            }
          } catch (e) {
            _showSnackBar('Error saving task: $e', isError: true);
          }
        },
      ),
    );
  }

  void _showSnackBar(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('TaskAssist', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: false,
        backgroundColor: AppColors.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () async {
              await _authService.logout();
              if (!context.mounted) return;
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: StreamBuilder<List<TaskModel>>(
        stream: _firestoreService.getTasks(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator(color: AppColors.primaryColor));
          }

          if (snapshot.hasError) {
            return Center(child: Text('Something went wrong. Please try again.', style: TextStyle(color: Colors.red.shade700)));
          }

          final tasks = snapshot.data ?? [];

          return RefreshIndicator(
            onRefresh: () async {
              setState(() {
                _quoteFuture = _quoteService.getRandomQuote();
              });
            },
            color: AppColors.primaryColor,
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Hello there!',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Here is your daily motivation:',
                    style: TextStyle(color: AppColors.subtitleColor, fontSize: 14),
                  ),
                  const SizedBox(height: 20),
                  
                  // Dynamic Motivational Quote Card
                  FutureBuilder<Map<String, String>>(
                    future: _quoteFuture,
                    builder: (context, quoteSnapshot) {
                      if (quoteSnapshot.connectionState == ConnectionState.waiting) {
                        return Container(
                          height: 100,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.cardColor,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primaryColor),
                          ),
                        );
                      }

                      final quote = quoteSnapshot.data ?? {
                        'content': 'The secret of getting ahead is getting started.',
                        'author': 'Mark Twain'
                      };

                      return Card(
                        color: AppColors.cardColor,
                        elevation: 0,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        child: Padding(
                          padding: const EdgeInsets.all(20.0),
                          child: Column(
                            children: [
                              Text(
                                '"${quote['content']}"',
                                style: const TextStyle(
                                  fontStyle: FontStyle.italic,
                                  fontSize: 16,
                                  height: 1.4,
                                  color: AppColors.textColor,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 12),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Text(
                                  '- ${quote['author']}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Your Tasks',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textColor.withValues(alpha: 0.9),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          '${tasks.length} Total',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primaryColor,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  if (tasks.isEmpty)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 80),
                        child: Column(
                          children: [
                            Icon(Icons.assignment_outlined, size: 60, color: Colors.grey.shade300),
                            const SizedBox(height: 16),
                            const Text(
                              'No tasks yet. Click + to add one!',
                              style: TextStyle(color: AppColors.subtitleColor, fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: tasks.length,
                      itemBuilder: (context, index) {
                        final task = tasks[index];
                        return TaskCard(
                          task: task,
                          onEdit: (t) => _showTaskDialog(task: t),
                          onDelete: (id) async {
                            try {
                              await _firestoreService.deleteTask(id);
                              _showSnackBar('Task removed');
                            } catch (e) {
                              _showSnackBar('Failed to delete task', isError: true);
                            }
                          },
                          onToggleStatus: (id, status) async {
                            try {
                              await _firestoreService.toggleTaskStatus(id, status);
                            } catch (e) {
                              _showSnackBar('Update failed', isError: true);
                            }
                          },
                        );
                      },
                    ),
                  const SizedBox(height: 80), // Space for FAB
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showTaskDialog(),
        backgroundColor: AppColors.primaryColor,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Task', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }
}
