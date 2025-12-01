import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo.dart';

class TodoCubit extends Cubit<List<Todo>> {
  TodoCubit() : super([]);

  void add(String title) {
    emit([...state, Todo(id: DateTime.now().toString(), title: title)]);
  }

  void toggle(String id) {
    emit(state
        .map((t) =>
            t.id == id ? Todo(id: t.id, title: t.title, isDone: !t.isDone) : t)
        .toList());
  }

  void delete(String id) {
    emit(state.where((t) => t.id != id).toList());
  }
}
