import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pnppk_test_task/view/buttons_grid.dart';
import 'package:pnppk_test_task/view/history_screen.dart';
import 'package:pnppk_test_task/view/io_space.dart';
import 'package:pnppk_test_task/view/switch_buttons_space.dart';

import '../cfg/buttons_cfg.dart';
import '../models/io_dto.dart';
import '../service/keyboard_handler.dart';

class Shell extends StatefulWidget {
  const Shell({super.key});

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  var cfg = ButtonsCfg().getSimpleButtons;
  var btnMessage = 'Калькулятор выражений';

  void _changeCfg() {
    if (cfg.length == ButtonsCfg().getSimpleButtons.length) {
      setState(() {
        cfg = ButtonsCfg().getAdvancedButtons;
        btnMessage = 'Обычный калькулятор';
        Provider.of<IODto>(context, listen: false).clearAll();
      });
    } else {
      setState(() {
        cfg = ButtonsCfg().getSimpleButtons;
        btnMessage = 'Калькулятор выражений';
        Provider.of<IODto>(context, listen: false).clearAll();
      });
    }
  }

  void _changeHistory() {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => HistoryScreen()
        )
    );
  }

@override
Widget build(BuildContext context) {
  return KeyboardListener(
    focusNode: FocusNode(),
    autofocus: true,
    onKeyEvent: KeyboardHandler(context).handelKey,
    child: Column(
      children: <Widget>[
        Expanded(
          flex: 1,
          child: SwitchButtonsSpace(
              switchMode: () => _changeCfg(),
              switchHistory: () => _changeHistory(),
              btnMessage: btnMessage
          ),
        ),
        Expanded(
            flex: 5,
            child: IOSpace()
        ),
        Expanded(
          flex: 11,
          child: ButtonsGrid(
            buttonsConfiguration: cfg,
          ),
        ),
      ],
    ),
  );
}}
