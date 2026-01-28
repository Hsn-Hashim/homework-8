import 'package:flutter/material.dart';

extension Nav on BuildContext{
  push(Widget target){
    Navigator.push(this, MaterialPageRoute(builder: (context) {
      return target;
    },));
  }
}