enum ButtonsEnum {

  clean(symbol: 'C', type: 1),
  delete(symbol: 'Del', type: 1),
  leftBracket(symbol: '(', type: 1),
  rightBracket(symbol: ')', type: 1),
  divide(symbol: '/', type: 1),
  plus(symbol: '+', type: 1),
  minus(symbol: '-', type: 1),
  multiply(symbol: '*', type: 1),
  equals(symbol: '=', type: 1),
  point(symbol: '.', type: 0),
  zero(symbol: '0', type: 0),
  one(symbol: '1', type: 0),
  two(symbol: '2', type: 0),
  three(symbol: '3', type: 0),
  four(symbol: '4', type: 0),
  five(symbol: '5', type: 0),
  six(symbol: '6', type: 0),
  seven(symbol: '7', type: 0),
  eight(symbol: '8', type: 0),
  nine(symbol: '9', type: 0);

  const ButtonsEnum({
    required this.symbol,
    required this.type
  });

  final String symbol;
  final int type;

  bool get isOperator => type == 1;
  bool get isNumber => type == 0;
}
