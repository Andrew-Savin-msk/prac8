import 'package:flutter/widgets.dart';
import '../models/goal_model.dart';
import 'goal_service.dart';

class GoalsScope extends StatefulWidget {
  final GoalService service;
  final Widget child;

  const GoalsScope({
    super.key,
    required this.service,
    required this.child,
  });

  static _GoalsScopeState of(BuildContext context) {
    final inherited = context.dependOnInheritedWidgetOfExactType<_GoalsInherited>();
    assert(inherited != null, 'GoalsScope не найден выше по дереву!');
    return inherited!.state;
  }

  static _GoalsScopeState read(BuildContext context) {
    final element = context.getElementForInheritedWidgetOfExactType<_GoalsInherited>();
    assert(element != null, 'GoalsScope не найден выше по дереву!');
    final inherited = element!.widget as _GoalsInherited;
    return inherited.state;
  }

  @override
  State<GoalsScope> createState() => _GoalsScopeState();
}

class _GoalsScopeState extends State<GoalsScope> {
  List<Goal> get goals => widget.service.goals;

  void addGoal(Goal goal) {
    setState(() => widget.service.addGoal(goal));
  }

  void deleteGoal(int index) {
    setState(() => widget.service.deleteGoal(index));
  }

  void addSubtask(Goal goal, String title) {
    setState(() {
      goal.subtasks.add(Subtask(title: title));
    });
  }

  void toggleSubtask(Goal goal, int subtaskIndex, bool value) {
    setState(() {
      goal.subtasks[subtaskIndex].done = value;
    });
  }

  void deleteCompleted() {
    setState(() {
      widget.service.goals.removeWhere((g) => g.isCompleted);
    });
  }

  void refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    return _GoalsInherited(
      state: this,
      child: widget.child,
    );
  }
}

class _GoalsInherited extends InheritedWidget {
  final _GoalsScopeState state;
  const _GoalsInherited({
    required this.state,
    required super.child,
  });

  @override
  bool updateShouldNotify(covariant _GoalsInherited oldWidget) => true;
}
