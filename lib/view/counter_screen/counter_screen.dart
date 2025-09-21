import 'package:counter_app_using_provider/controller/counter_screen_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 147, 113, 11),
      appBar: AppBar(
        backgroundColor: Colors.transparent,

        title: Text(
          "COUNTER SCREEN",
          style: TextStyle(fontWeight: FontWeight.w700, fontSize: 25),
        ),
        centerTitle: true,
      ),

      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(
              onPressed: () {
                context.read<CounterScreenController>().decrement();
              },
              icon: Icon(Icons.remove, color: Colors.black),
            ),
            SizedBox(width: 20),

            // ******* In this case each and every time the builder is work and that causes app efficiency
            // Text(
            //   "${context.watch<CounterScreenController>().count}",
            //   style: TextStyle(
            //     color: Colors.black,
            //     fontWeight: FontWeight.bold,
            //     fontSize: 50,
            //   ),
            // ),

            // ************* to avoid this use consumer
            Consumer<CounterScreenController>(
              builder:
                  (context, value, child) => Text(
                    value.count.toString(),
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 50,
                    ),
                  ),
            ),
            SizedBox(width: 20),
            IconButton(
              onPressed: () {
                context.read<CounterScreenController>().increment();
              },
              icon: Icon(Icons.add, color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
