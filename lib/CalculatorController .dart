import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:math_expressions/math_expressions.dart';

class CalculatorController extends GetxController {
  var display = '0'.obs;
  var history = <String>[].obs; // 

  final _box = Hive.box('history');

  @override
  void onInit() {
    super.onInit();
    
    history.value = _box.values.cast<String>().toList();
  }

  bool _isOp(String s) => ['+', '-', '×', '÷'].contains(s);

  void press(String v) {
    String d = display.value;

    if (v == 'C') {
      display.value = '0';
      return;
    }
    if (v == 'DEL') {
      display.value = d.length > 1 ? d.substring(0, d.length - 1) : '0';
      return;
    }
    if (v == '=') {
      _calculate();
      return;
    }

    if (_isOp(v) && _isOp(d[d.length - 1])) {
      display.value = d.substring(0, d.length - 1) + v;
      return;
    }

    display.value = (d == '0') ? v : d + v;
  }

  void _calculate() {
    try {
      String exp = display.value;
      if (_isOp(exp[exp.length - 1])) {
        exp = exp.substring(0, exp.length - 1);
      }
      exp = exp.replaceAll('×', '*').replaceAll('÷', '/');

      Parser p = Parser();
      Expression expression = p.parse(exp);
      double eval = expression.evaluate(EvaluationType.REAL, ContextModel());

      String result =
          (eval % 1 == 0) ? eval.toInt().toString() : eval.toString();

      
      String entry = "$exp = $result";
      _box.add(entry);
      history.add(entry);

      display.value = result;
    } catch (e) {
      display.value = 'Error';
    }
  }
}
