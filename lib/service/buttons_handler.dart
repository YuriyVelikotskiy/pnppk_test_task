import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:pnppk_test_task/models/history_dto.dart';
import 'package:pnppk_test_task/service/history_storage.dart';

import '../enums/buttons_enum.dart';
import '../models/io_dto.dart';
import 'counter.dart';

class ButtonsHandler {
  BuildContext context;

  ButtonsHandler(this.context);

  void onPressed(ButtonsEnum symbol) {
    if(Provider.of<IODto>(context, listen: false).haveOldExpression){
      Provider.of<IODto>(context, listen: false).clearInput();
      Provider.of<IODto>(context, listen: false).clearOutput();
      Provider.of<IODto>(context, listen: false).lastAnsToRequest();
      Provider.of<IODto>(context, listen: false).switchOldExpressionToFalse();
    }

    if(symbol == ButtonsEnum.equals) {
      _exceptionCheck();
      String input = Provider.of<IODto>(context, listen: false).getRequest;
      String ans = Counter().calculate(input);
      Provider.of<IODto>(context, listen: false).clearInput();
      Provider.of<IODto>(context, listen: false).addChar("$input = $ans");
      if(!ans.contains('Ошибка: ')){
        Provider.of<IODto>(context, listen: false).setResponse(ans);
        Provider.of<IODto>(context, listen: false).setLastAns(ans);
        Provider.of<IODto>(context, listen: false).switchOldExpressionToTrue();
        var historyDto = HistoryDto(expression: input, answer: ans);
        HistoryStorage.addToStorage(historyDto);
      }else{
        Provider.of<IODto>(context, listen: false).switchExceptionToTrue();
      }
    } else if(symbol == ButtonsEnum.clean){
      Provider.of<IODto>(context, listen: false).clearAll();
    } else if(symbol == ButtonsEnum.delete){
      _exceptionCheck();
      Provider.of<IODto>(context, listen: false).deleteChar();
    } else {
      _exceptionCheck();
      Provider.of<IODto>(context, listen: false).addChar(symbol.symbol);
    }
  }

  void _exceptionCheck(){
    if(Provider.of<IODto>(context, listen: false).haveException){
      Provider.of<IODto>(context, listen: false).clearAll();
      Provider.of<IODto>(context, listen: false).switchExceptionToFalse();
    }
  }
}