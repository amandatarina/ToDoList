import 'package:flutter/foundation.dart';
import '../models/todo.dart';

class TodoProvider with ChangeNotifier {
  final List<Todo> _todos = [];

  List<Todo> get todos => _todos;

  void addTodo(String title) {
    if (title.trim().length >= 3) {
      _todos.add(Todo(title: title));
      notifyListeners();
    }
  }

  void toggleTodoStatus(Todo todo) {
    todo.toggleDone();
    notifyListeners();
  }

  void removeTodo(Todo todo) {
    _todos.remove(todo);
    notifyListeners();
  }
}
