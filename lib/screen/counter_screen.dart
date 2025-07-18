import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/container.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:provider/provider.dart';
import 'package:test_flutter/provider/aritmatiksum_provider.dart';
import 'package:test_flutter/provider/counter_provider.dart';

class CounterScreenX extends StatefulWidget {
  const CounterScreenX({super.key});

  @override
  State<CounterScreenX> createState() => _CounterScreenXState();
}

class _CounterScreenXState extends State<CounterScreenX> {
  late AritmatiksumProvider aritmatiksumProvider;
  late IncrementCounterProvider incrementCounterProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    aritmatiksumProvider =
        Provider.of<AritmatiksumProvider>(context, listen: true);
    incrementCounterProvider =
        Provider.of<IncrementCounterProvider>(context, listen: true);
    return Scaffold(
      appBar: AppBar(title: const Text('Counter dengan Aritmatika - Ketut')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Nilai Counter: ${incrementCounterProvider.counter}',
                style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 10),
            Text(
                'Jumlah bilangan aritmatika dari 1 hingga ${incrementCounterProvider.counter}: ${aritmatiksumProvider.aritmatikSum(incrementCounterProvider.counter)}',
                style: const TextStyle(fontSize: 18, color: Colors.blue)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: incrementCounterProvider.increment,
              child: const Text('Tambah Counter'),
            ),
          ],
        ),
      ),
    );
  }
}
