import 'package:flutter/material.dart';
import 'package:pnppk_test_task/models/history_dto.dart';
import 'package:pnppk_test_task/service/history_storage.dart';

class HistoryScreen extends StatefulWidget {

  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<HistoryDto> _history= [];

  void _loadHistory() async {
    HistoryStorage.loadFromStorage()
        .then((dataFromJson){
          setState(() {
            _history = dataFromJson;
          });
    }).catchError((e){
      print('Error: $e');
    });
  }

  @override
  Widget build(BuildContext context) {
    _loadHistory();
    return Scaffold(
      appBar: AppBar(
          title: Text('История'),
          backgroundColor: Colors.grey,
      ),
      body: Container(
        color: Colors.grey,
        child: ListView.builder(
            itemCount: _history.length,
            itemBuilder: (context, index){
              final item = _history[index];
              return Card(
                child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                    item.toString(),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 15),
                ),
                ),
              );
            }
        ),
      )
    );
  }
}
