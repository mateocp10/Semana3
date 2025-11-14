import 'package:flutter/material.dart';
import 'package:semana_3_practica/counter_buttons.dart';
import 'package:semana_3_practica/counter_provider.dart';
import 'package:semana_3_practica/counter_text.dart';
import 'package:provider/provider.dart';

/*class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _increment() {
    setState(() {
      _counter++;
    });
  }

  void _decrement() {
    setState(() {
      _counter--;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador con setState'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CounterText(value: _counter),
          const SizedBox(height: 10),
          CounterButtons(
            onIncrement: _increment,
            onDecrement: _decrement,
          ),
        ],
      ),
    );
  }
}
*/

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});
  @override
  Widget build(BuildContext context) {
    final value = context.watch<CounterProvider>().value;
    return Scaffold(
      appBar: AppBar(title: const Text('Contador con Provider')),
      body: Column(
        children: [
          CounterText(value: value),
          SizedBox(height: 16),
          CounterButtons(),
        ],
      ),
    );
  }
}
