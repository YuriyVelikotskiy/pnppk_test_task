import 'package:flutter/material.dart';

class IODto extends ChangeNotifier {
  var _request = "";
  var _response = "0";
  var _lastAns = "";
  bool _oldExpression = false;
  bool _haveException = false;


  String get getRequest{
    return _request;
  }

  String get getResponse{
    return _response;
  }

  String get getLastAns{
    return _lastAns;
  }

  bool get haveOldExpression{
    return _oldExpression;
  }

  bool get haveException{
    return _haveException;
  }

  void lastAnsToRequest(){
    _request = _lastAns;
    _lastAns = "";
  }

  void setLastAns(String ans){
    _lastAns = ans;
  }

  void setResponse(String ans){
      _response = ans;
      notifyListeners();
  }

  void addChar(String char){
    _request = _request + char;
    notifyListeners();
  }

  void deleteChar(){
    if(_request.isNotEmpty){
      _request = _request.substring(0, _request.length - 1);
      notifyListeners();
    }
  }

  void clearInput(){
    _request = "";
    notifyListeners();
  }

  void clearOutput(){
    _response = "0";
    notifyListeners();
  }

  void switchOldExpressionToFalse() {
    _oldExpression = false;
  }

  void switchOldExpressionToTrue() {
    _oldExpression = true;
  }

  void switchExceptionToFalse() {
    _haveException = false;
  }

  void switchExceptionToTrue() {
    _haveException = true;
  }

  void clearAll() {
    _request = "";
    _response = "0";
    _lastAns = "";
    _oldExpression = false;
    _haveException = false;
    notifyListeners();
  }
}
