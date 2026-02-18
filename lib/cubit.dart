import 'package:flutter_bloc/flutter_bloc.dart';
import 'model.dart';
import 'stste.dart';

class TodoCubit extends Cubit<TodoState>{
  TodoCubit() : super(const TodoState());

  void addTodo(String title, String description){
    final newTodo = TodoModel(title: title, description: description);
    final updatedList = List<TodoModel>.from(state.todos)..add(newTodo);
    emit(TodoState(todos: updatedList));
  }
}