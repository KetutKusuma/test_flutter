import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_flutter/provider/aritmatiksum_provider.dart';
import 'package:test_flutter/provider/counter_provider.dart';
import 'package:test_flutter/screen/counter_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => IncrementCounterProvider()),
        ChangeNotifierProvider(create: (_) => AritmatiksumProvider()),
      ],
      child: MaterialApp(
        title: 'Technical Assessment Jobseeker 2025',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        initialRoute: '/counter',
        routes: {
          '/counter': (context) => const CounterScreenX(),
        },
      ),
    );
  }
}

// class CounterPage extends StatefulWidget {
//   const CounterPage({Key? key}) : super(key: key);

//   @override
//   State<CounterPage> createState() => _CounterPageState();
// }

// class _CounterPageState extends State<CounterPage> {
//   ///berada di provider IncrementProvider
//   int _counter = 0;
//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//     });
//   }

//   ///berada di provider AritmaticProvider
//   int _aritmatikSum(int n) {
//     return (n * (n + 1)) ~/ 2;
//   }

//   @override
//   initState() {
//     _counter = 10;
//     super.initState;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Counter dengan Aritmatika')),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: <Widget>[
//             Text('Nilai Counter: $_counter',
//                 style: const TextStyle(fontSize: 24)),
//             const SizedBox(height: 10),
//             Text(
//                 'Jumlah bilangan aritmatika dari 1 hingga $_counter: ${_aritmatikSum(_counter)}',
//                 style: const TextStyle(fontSize: 18, color: Colors.blue)),
//             const SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: _incrementCounter,
//               child: const Text('Tambah Counter'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
