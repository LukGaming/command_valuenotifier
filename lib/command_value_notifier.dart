import 'package:command_valuenotifier/result.dart';
import 'package:flutter/material.dart';

typedef CommandAction0<T> = Future<Result<T>> Function();

sealed class CommandState<T> {}

class Iddle<T> extends CommandState<T> {}

class Running<T> extends CommandState<T> {}

class CompletedState<T> extends CommandState<T> {
  final T value;

  CompletedState(this.value);
}

class ErrorState<T> extends CommandState<T> {
  final Exception error;

  ErrorState(this.error);
}

abstract class CommandValueNotifier<T> {
  final ValueNotifier<CommandState<T>> _result = ValueNotifier(Iddle());

  ValueNotifier<CommandState<T>> get result => _result;

  Future<void> _execute(Future<Result<T>> Function() action) async {
    if (_result.value is Running) {
      print("Running");
      return;
    }
    _result.value = Running();

    try {
      final result = await action();
      switch (result) {
        case Ok<T>():
          _result.value = CompletedState(result.asOk.value);
        case Error<T>(:final error):
          _result.value = ErrorState(error);
      }
    } on Exception catch (error) {
      _result.value = ErrorState(error);
    }
  }

  void clear() {
    _result.value = Iddle();
  }
}

class Command0<T> extends CommandValueNotifier<T> {
  final CommandAction0<T> action;

  Command0(this.action);

  Future<void> execute() async {
    await _execute(action);
  }
}

// running
// completed
// error
