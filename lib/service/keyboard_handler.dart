import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../enums/buttons_enum.dart';
import 'buttons_handler.dart';

class KeyboardHandler {
  BuildContext context;

  KeyboardHandler(this.context);

  void handelKey(KeyEvent event) {
    if (event is KeyDownEvent) {
      String? chr = event.character;

      if (chr != null && RegExp(r'\d+(?:\.\d+)?|[+\-*/().]').hasMatch(chr)) {
        for (var bnt in ButtonsEnum.values) {
          if (bnt.symbol == chr) ButtonsHandler(context).onPressed(bnt);
        }
      }
      if (LogicalKeyboardKey.backspace == event.logicalKey) {
        ButtonsHandler(context).onPressed(ButtonsEnum.delete);
      }
      if (LogicalKeyboardKey.enter == event.logicalKey){
        ButtonsHandler(context).onPressed(ButtonsEnum.equals);
      }
    }
  }
}
