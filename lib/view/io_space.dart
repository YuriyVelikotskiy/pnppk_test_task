import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/io_dto.dart';

class IOSpace extends StatefulWidget {
  const IOSpace({super.key});

  @override
  State<IOSpace> createState() => _IOSpaceState();
}

class _IOSpaceState extends State<IOSpace> {

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey,
      alignment: Alignment.bottomCenter,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          SizedBox(height: 15),
          Container(
              padding: EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Text(
                Provider.of<IODto>(context).getRequest,
                style: TextStyle(fontSize: 25),
              )
          ),
          Container(
              padding: EdgeInsets.all(20),
              alignment: Alignment.bottomRight,
              child: Text(
                Provider.of<IODto>(context).getResponse,
                style: TextStyle(fontSize: 30),
              )
          )
        ],
      ),
    );
  }
}
