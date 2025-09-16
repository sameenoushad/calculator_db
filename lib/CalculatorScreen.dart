import 'package:calculator_db/CalculatorController%20.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';


class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(CalculatorController());

    final buttons = [
      'C', 'DEL', '÷', '×',
      '7', '8', '9', '-',
      '4', '5', '6', '+',
      '1', '2', '3', '=',
      '0', '.'
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(20),
                alignment: Alignment.bottomRight,
                child: Obx(() => Text(
                      ctrl.display.value,
                      style: const TextStyle(
                          fontSize: 48, color: Colors.white),
                    )),
              ),
            ),

            // Buttons
            Expanded(
              flex: 2,
              child: GridView.builder(
                itemCount: buttons.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4),
                itemBuilder: (context, i) {
                  final b = buttons[i];
                  return Padding(
                    padding: const EdgeInsets.all(4),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ['+', '-', '×', '÷', '=']
                                .contains(b)
                            ? Colors.orange
                            : Colors.grey.shade800,
                      ),
                      onPressed: () => ctrl.press(b),
                      child: Text(b,
                          style: const TextStyle(
                              fontSize: 24, color: Colors.white)),
                    ),
                  );
                },
              ),
            ),

            // History
            Expanded(
              child: Obx(() => ListView.builder(
                    itemCount: ctrl.history.length,
                    itemBuilder: (context, i) => ListTile(
                      title: Text(
                        ctrl.history[i],
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
