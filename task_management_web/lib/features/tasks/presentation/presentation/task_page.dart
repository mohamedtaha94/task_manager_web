import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_management_web/features/tasks/presentation/presentation/task_cubit.dart';

class TaskPage extends StatelessWidget {
  const TaskPage({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<TaskCubit>().loadTasks();

    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Padding(
            padding: EdgeInsets.all(24.w),
            child: BlocBuilder<TaskCubit, TaskState>(
              builder: (_, state) {
                if (state is TaskLoaded) {
                  return ListView.separated(
                    itemCount: state.tasks.length,
                    separatorBuilder: (_, __) => SizedBox(height: 12.h),
                    itemBuilder: (_, i) {
                      final task = state.tasks[i];
                      return Card(
                        child: ListTile(
                          title: Text(task.title),
                          subtitle: Text(task.description),
                          trailing: DropdownButton<String>(
                            value: task.status,
                            items: const [
                              DropdownMenuItem(value: 'pending', child: Text('Pending')),
                              DropdownMenuItem(value: 'in_progress', child: Text('In Progress')),
                              DropdownMenuItem(value: 'done', child: Text('Done')),
                            ],
                            onChanged: (v) => context
                                .read<TaskCubit>()
                                .updateTask(task.copyWith(status: v)),
                          ),
                        ),
                      );
                    },
                  );
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ),
      ),
    );
  }
}
