import 'dart:convert';
import 'dart:io';

import 'package:pnppk_test_task/models/history_dto.dart';

class HistoryStorage {
  static const String _fileName = 'data.json';

  static void addToStorage(HistoryDto newData) async {
    final file = File(_fileName);

    final updatedJsonString = jsonEncode(newData);
    await file.writeAsString('$updatedJsonString\n', mode: FileMode.append, flush: true);
  }

  static Future<List<HistoryDto>> loadFromStorage() async {
    final file = File(_fileName);
    try {
      if(await file.exists()){
        final history = await file.readAsLines();
        if(!history.isEmpty){
          final jsonList = [];
          for(final line in history){
            final data = jsonDecode(line);
            jsonList.add(data);
          }
          return HistoryDto.listFromJson(jsonList);
        }
          return [];
        } else {
          return [];
        }
    } catch (e) {
      return [];
    }
  }
}
