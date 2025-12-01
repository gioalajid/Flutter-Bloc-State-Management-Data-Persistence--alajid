import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo_cubit.dart';
import 'todo.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFAFDF7), Color(0xFFEAF2E8)],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 80),
            const Text(
              "My Tasks",
              style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2D4A3F)),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: BlocBuilder<TodoCubit, List<Todo>>(
                builder: (context, todos) {
                  if (todos.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.check_circle,
                              size: 100,
                              color: const Color(0xFF6B9080).withOpacity(0.6)),
                          const SizedBox(height: 24),
                          const Text("All done!",
                              style: TextStyle(
                                  fontSize: 28, color: Color(0xFF4A6B5F))),
                          const Text("Time to relax",
                              style: TextStyle(
                                  fontSize: 18, color: Color(0xFF8A9A8E))),
                        ],
                      ),
                    );
                  }

                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      final todo = todos[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        elevation: 12,
                        shadowColor: const Color(0xFF6B9080).withOpacity(0.15),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24)),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          leading: Transform.scale(
                            scale: 1.4,
                            child: Checkbox(
                              value: todo.isDone,
                              activeColor: const Color(0xFF6B9080),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                              onChanged: (_) =>
                                  context.read<TodoCubit>().toggle(todo.id),
                            ),
                          ),
                          title: Text(
                            todo.title,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: todo.isDone
                                  ? Colors.grey[600]
                                  : const Color(0xFF2D4A3F),
                              decoration: todo.isDone
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete_rounded,
                                color: Color(0xFFCF6679)),
                            onPressed: () =>
                                context.read<TodoCubit>().delete(todo.id),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6B9080),
        elevation: 10,
        child: const Icon(Icons.add, size: 32),
        onPressed: () {
          showDialog(
            context: context,
            builder: (_) => AlertDialog(
              backgroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
              title: const Text("New Task"),
              content: TextField(
                controller: controller,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: "What needs to be done?",
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide.none),
                  filled: true,
                  fillColor: Colors.grey[100],
                ),
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel")),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6B9080)),
                  onPressed: () {
                    if (controller.text.trim().isNotEmpty) {
                      context.read<TodoCubit>().add(controller.text.trim());
                      controller.clear();
                      Navigator.pop(context);
                    }
                  },
                  child:
                      const Text("Add", style: TextStyle(color: Colors.white)),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
