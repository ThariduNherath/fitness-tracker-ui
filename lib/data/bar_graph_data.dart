import 'package:fitness_tracker/models/bar_graph_model.dart';
import 'package:fitness_tracker/models/graph_model.dart';
import 'package:flutter/material.dart';

class BarGraphData {
  final data = [
    BarGraphModel(
      lable: "Calories Burn",
      color: Color.fromARGB(255, 90, 128, 254),

      graph: [
        GraphModel(x: 0, y: 8),
        GraphModel(x: 1, y: 10),
        GraphModel(x: 2, y: 7),
        GraphModel(x: 3, y: 4),
        GraphModel(x: 4, y: 1),
        GraphModel(x: 5, y: 6),
      ],
    ),
     BarGraphModel(
      lable: "Protein",
      color: Color.fromARGB(255, 174, 0, 255),

      graph: [
        GraphModel(x: 0, y: 8),
        GraphModel(x: 1, y: 10),
        GraphModel(x: 2, y: 7),
        GraphModel(x: 3, y: 4),
        GraphModel(x: 4, y: 1),
        GraphModel(x: 5, y: 6),
      ],
    ),
     BarGraphModel(
      lable: "Carbs Intake",
      color: Color.fromARGB(255,3, 247, 178),

      graph: [
        GraphModel(x: 0, y: 8),
        GraphModel(x: 1, y: 10),
        GraphModel(x: 2, y: 2),
        GraphModel(x: 3, y: 4),
        GraphModel(x: 4, y: 1),
        GraphModel(x: 5, y: 6),
      ],

    
    ),

      

  
  ];

  final lable = ["M","T","W","T","F","S",];
}
