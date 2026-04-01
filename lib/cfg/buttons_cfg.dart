import 'package:pnppk_test_task/enums/buttons_enum.dart';

class ButtonsCfg {

  late final List<ButtonsEnum> _simpleButtons;
  late final List<ButtonsEnum> _advancedButtons;

  ButtonsCfg(){
    _simpleButtons = [
      ButtonsEnum.clean,
      ButtonsEnum.divide,
      ButtonsEnum.multiply,
      ButtonsEnum.seven,
      ButtonsEnum.eight,
      ButtonsEnum.nine,
      ButtonsEnum.minus,
      ButtonsEnum.four,
      ButtonsEnum.five,
      ButtonsEnum.six,
      ButtonsEnum.plus,
      ButtonsEnum.one,
      ButtonsEnum.two,
      ButtonsEnum.three,
      ButtonsEnum.equals,
      ButtonsEnum.delete,
      ButtonsEnum.zero,
      ButtonsEnum.point,
    ];
    _advancedButtons = [
      ButtonsEnum.clean,
      ButtonsEnum.leftBracket,
      ButtonsEnum.rightBracket,
      ButtonsEnum.divide,
      ButtonsEnum.seven,
      ButtonsEnum.eight,
      ButtonsEnum.nine,
      ButtonsEnum.multiply,
      ButtonsEnum.four,
      ButtonsEnum.five,
      ButtonsEnum.six,
      ButtonsEnum.minus,
      ButtonsEnum.one,
      ButtonsEnum.two,
      ButtonsEnum.three,
      ButtonsEnum.plus,
      ButtonsEnum.delete,
      ButtonsEnum.zero,
      ButtonsEnum.point,
      ButtonsEnum.equals
    ];
  }

  List<ButtonsEnum> get getSimpleButtons => _simpleButtons;

  List<ButtonsEnum> get getAdvancedButtons => _advancedButtons;
}
