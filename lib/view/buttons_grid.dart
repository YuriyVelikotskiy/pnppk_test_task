import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:pnppk_test_task/enums/buttons_enum.dart';
import 'package:pnppk_test_task/service/buttons_handler.dart';
import 'button.dart';

class ButtonsGrid extends StatefulWidget {
  final List<ButtonsEnum> buttonsConfiguration;

  const ButtonsGrid({super.key, required this.buttonsConfiguration});

  @override
  State<ButtonsGrid> createState() => _ButtonsGridState();
}

class _ButtonsGridState extends State<ButtonsGrid> {

  @override
  Widget build(BuildContext context) {
    final List<Widget> tiles = _buildTiles(context, widget.buttonsConfiguration);

    return StaggeredGrid.count(
      crossAxisCount: 4,
      mainAxisSpacing: 0,
      crossAxisSpacing: 0,
      children: tiles,
    );
  }

  List<Widget> _buildTiles(
    BuildContext context,
    List<ButtonsEnum> buttonsConfiguration,
  ) {
    List<Widget> result = [];
    for (int key = 0; key < buttonsConfiguration.length; key++) {
      var crossAxisCellCount = 1;
      var mainAxisCellCount = 1;
      var symbol = buttonsConfiguration[key];
      var button = _buildButtons(context, symbol);

      if(!buttonsConfiguration.contains(ButtonsEnum.rightBracket) && symbol.symbol == ButtonsEnum.clean.symbol){
        crossAxisCellCount = 2;
      }

      if(!buttonsConfiguration.contains(ButtonsEnum.rightBracket) && symbol.symbol == ButtonsEnum.equals.symbol){
        mainAxisCellCount = 2;
      }

      result.add(
        StaggeredGridTile.count(
          crossAxisCellCount: crossAxisCellCount,
          mainAxisCellCount: mainAxisCellCount,
          child: button,
        ),
      );
    }
    return result;
  }

  Button _buildButtons(
      BuildContext context,
      ButtonsEnum symbol)
  {
    String str = symbol.symbol;
    Color textColor = Colors.white;
    Color color = Colors.grey;
    if (symbol.isOperator) {
      color = Colors.blueGrey;
    }
    if (ButtonsEnum.equals.symbol == str) {
      color = Colors.deepOrange;
    }
    if (ButtonsEnum.clean.symbol == str) {
      color = Colors.red;
    }
    return Button(
        buttonText: str,
        color: color,
        textColor: textColor,
        onPressed: () => ButtonsHandler(context).onPressed(symbol),
    );
  }
}
