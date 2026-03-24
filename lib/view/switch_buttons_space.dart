import 'package:flutter/material.dart';

class SwitchButtonsSpace extends StatelessWidget {

  final VoidCallback? switchMode;
  final VoidCallback? switchHistory;
  final String? btnMessage;
  final double fontSize = 12;

  const SwitchButtonsSpace({super.key, this.switchMode, this.switchHistory, this.btnMessage});


  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey,
      alignment: Alignment.center,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: ElevatedButton(
                onPressed: switchMode,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                  ),
                ),
                child: Text(btnMessage!, style: TextStyle(fontSize: fontSize))
            ),
          ),
          Expanded(
            child: ElevatedButton(
                onPressed: switchHistory,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                  ),
                ),
                child: Text('История', style: TextStyle(fontSize: fontSize)),
            ),
          ),
        ],
      ),
    );
  }

}
