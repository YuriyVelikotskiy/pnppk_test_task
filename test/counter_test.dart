import 'package:test/test.dart';
import 'package:pnppk_test_task/service/counter.dart';

void main() {
  group('Преобразование инфиксной записи в постфиксную (toPostfix)', () {
    test('Простое сложение', () {
      List<String> list = ['333', '444', '+'];
      expect(Counter().toPostfix('333 + 444'), equals(list));
    });

    test('Умножение имеет приоритет', () {
      List<String> list = ['2', '3', '4', '*', '+'];
      expect(Counter().toPostfix('2 + 3 * 4'), equals(list));
    });

    test('Скобки меняют приоритет', () {
      List<String> list = ['2', '3', '+', '4', '*'];
      expect(Counter().toPostfix('(2 + 3) * 4'), equals(list));
    });

    test('Вложенные скобки', () {
      List<String> list = ['2', '3', '+', '4', '*', '1', '-'];
      expect(Counter().toPostfix('((2 + 3) * 4) - 1'), equals(list));
    });

    test('Деление и умножение', () {
      List<String> list = ['10', '2', '/', '3', '*'];
      expect(Counter().toPostfix('10 / 2 * 3'), equals(list));
    });

    test('Вычитание и сложение', () {
      List<String> list = ['5', '2', '-', '1', '+'];
      expect(Counter().toPostfix('5 - 2 + 1'), equals(list));
    });

    test('Дробные числа', () {
      List<String> list = ['3.5', '2.1', '+'];
      expect(Counter().toPostfix('3.5 + 2.1'), equals(list));
    });
  });

  group('Вычисление записи (calculateExpression)', () {
    test('Простое сложение', () {
      List<String> list = ['3', '4', '+'];
      expect(Counter().calculateExpression(list), equals('7.0'));
    });

    test('Простое вычитание', () {
      List<String> list = ['10', '3', '-'];
      expect(Counter().calculateExpression(list), equals('7.0'));
    });

    test('Простое умножение', () {
      List<String> list = ['5', '4', '*'];
      expect(Counter().calculateExpression(list), equals('20.0'));
    });

    test('Простое деление', () {
      List<String> list = ['20', '4', '/'];
      expect(Counter().calculateExpression(list), equals('5.0'));
    });

    test('Цепочка операций', () {
      List<String> list = ['2','3','+', '4', '*'];
      expect(Counter().calculateExpression(list), equals('20.0'));
    });

    test('Дробный результат', () {
      List<String> list = ['7', '2', '/'];
      expect(Counter().calculateExpression(list), equals('3.5'));
    });

    test('Целочисленный результат с дробными числами', () {
      List<String> list = ['6.0', '2.0', '/'];
      expect(Counter().calculateExpression(list), equals('3.0'));
    });
  });

  group('Полное вычисление', () {
    test('Простое выражение', () {
      expect(Counter().calculate('3 + 4'), equals('7.0'));
    });

    test('Приоритет умножения', () {
      expect(Counter().calculate('2 + 3 * 4'), equals('14.0'));
    });

    test('Скобки', () {
      expect(Counter().calculate('(2 + 3) * 4'), equals('20.0'));
    });

    test('Сложное выражение со скобками', () {
      expect(Counter().calculate('5 + (1 + 2) * 4 - 3'), equals('14.0'));
    });

    test('Деление и вычитание', () {
      expect(Counter().calculate('10 / 2 - 3'), equals('2.0'));
    });

    test('Дробные числа в выражении', () {
      expect(Counter().calculate('3.5 + 2.5'), equals('6.0'));
    });
  });

  group('Обработка ошибок', () {
    test('Непарные скобки — лишняя открывающая', () {
      expect(Counter().calculate('(3 + 4'), equals('Ошибка: Непарные скобки'));
    });

    test('Непарные скобки — лишняя закрывающая', () {
      expect(Counter().calculate('3 + 4)'), equals('Ошибка: Непарные скобки'));
    });

    test('Деление на ноль', () {
      expect(Counter().calculate('5 / 0'), equals('Ошибка: Деление на ноль'));
    });

    test('Некорректное выражение', () {
      expect(Counter().calculate('3 % 4'), equals('Ошибка: Некорректное выражение'));
    });

    test('Недостаточное количество операндов', () {
      expect( Counter().calculate('+'), equals('Ошибка: Недостаточно операндов для оператора +'));
    });

    test('Лишние значения в стеке после вычисления', () {
      List<String> list = ['3', '4', '5', '+'];
      expect(() =>  Counter().calculateExpression(list), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('Некорректное выражение'))));
    });

    test('Пустое выражение', () {
      expect(Counter().calculate(''), equals('Ошибка: Некорректное выражение'));
    });
  });
}
