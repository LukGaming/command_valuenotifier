import 'package:command_valuenotifier/command_value_notifier.dart';
import 'package:command_valuenotifier/result.dart';
import 'package:command_valuenotifier/viewmodel.dart';
import 'package:flutter/material.dart';

class CommandExample extends StatefulWidget {
  final Viewmodel viewmodel;
  const CommandExample({
    super.key,
    required this.viewmodel,
  });

  @override
  State<CommandExample> createState() => _CommandExampleState();
}

class _CommandExampleState extends State<CommandExample> {
  @override
  void initState() {
    super.initState();
    widget.viewmodel.command.execute();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Command com ValueNotifier"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ValueListenableBuilder(
              valueListenable: widget.viewmodel.command.result,
              builder: (context, value, child) {
                switch (value) {
                  case Iddle():
                    return SizedBox.shrink();
                  case Running():
                    return CircularProgressIndicator();
                  case CompletedState(:final value):
                    return Expanded(
                      child: ListView.builder(
                        itemCount: value.length,
                        itemBuilder: (context, index) {
                          return Text("Produto $index");
                        },
                      ),
                    );
                  case ErrorState(:final error):
                    return Text(error.toString());
                }
              },
            ),
            ElevatedButton(
              onPressed: () {
                widget.viewmodel.command.execute();
              },
              child: Text("Reexecute"),
            )
          ],
        ),
      ),
    );
  }
}
