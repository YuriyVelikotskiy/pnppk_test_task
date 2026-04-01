import 'package:pnppk_test_task/models/operator.dart';

class Counter {
  static const List<Operator> operators = [
    Operator('+', 1),
    Operator('-', 1),
    Operator('*', 2),
    Operator('/', 2)
  ];

  String calculate(String input){
    try{
      final List<String> postfix = toPostfix(input);
      final String result = calculateExpression(postfix);
      return result;
    } on FormatException catch (e){
      return 'Ошибка: ${e.message}';
    }
    catch (e){
      return 'Ошибка: ${e.toString()}';
    }
  }

  List<String> toPostfix(String input) {
    final List<String> output = [];
    final List<String> operatorsStack = [];

    final RegExp tokenRegex = RegExp(r'\d+(?:\.\d+)?|[+\-*/()]');
    final Iterable<Match> matches = tokenRegex.allMatches(input);
    final List<String> tokens = matches.map((m) => m.group(0)!).toList();

    for (final token in tokens){
      if(_isNumber(token)){
        output.add(token);
      } else if(token == '('){
        operatorsStack.add(token);
      } else if(token == ')'){
        while(operatorsStack.isNotEmpty && operatorsStack.last != '(') {
          output.add(operatorsStack.removeLast());
        }
        if (operatorsStack.isEmpty) {
          throw FormatException('Непарные скобки');
        }
        operatorsStack.removeLast();
      } else if(_isOperator(token)){
        while (operatorsStack.isNotEmpty && operatorsStack.last != '(' && _getPriority(operatorsStack.last) >= _getPriority(token)){
          output.add(operatorsStack.removeLast());
        }
        operatorsStack.add(token);
      }
    }

    while (operatorsStack.isNotEmpty) {
      if (operatorsStack.last == '(' || operatorsStack.last == ')'){
        throw FormatException('Непарные скобки');
      }
      output.add(operatorsStack.removeLast());
    }

    return output;
  }

  bool _isNumber(String token){
    return double.tryParse(token) != null;
  }

  bool _isOperator(String token){
    return operators.any((operator) => operator.symbol == token);
  }

  int _getPriority(String token){
    final Operator operator = operators.firstWhere((opItem) => opItem.symbol == token, orElse: () => Operator('', 0));
    return operator.priority;
  }

  String calculateExpression(List<String> postfix) {
    final List<String> tokens = postfix;
    final List<double> stack = [];

    for (final token in tokens){
      if(_isNumber(token)){
        stack.add(double.parse(token));
      } else if (_isOperator(token)){
        if(stack.length<2){
          throw FormatException('Недостаточно операндов для оператора $token');
        }
        final double second = stack.removeLast();
        final double first = stack.removeLast();
        final double result = _calc(token, first, second);
        stack.add(result);
      } else {
        throw FormatException('Неизвестный оператор $token');
      }
    }
    if (stack.length != 1){
      throw FormatException('Некорректное выражение');
    }
    final String result = stack.first.toString();
    return result;
  }

  double _calc(String token, double first, double second) {
    switch (token) {
      case '+': return first + second;
      case '-': return first - second;
      case '*': return first * second;
      case '/':
        if (second == 0) throw FormatException('Деление на ноль');
        return first / second;
      default: throw FormatException('Неизвестный оператор: $token');
    }
  }
}
