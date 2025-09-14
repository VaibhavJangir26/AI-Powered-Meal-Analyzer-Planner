import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

class FlutterToast{

  static showToast(String msg){
    Fluttertoast.showToast(
        msg: msg,
        backgroundColor: Colors.blue,
        fontSize: 14,
        gravity: ToastGravity.BOTTOM,
        textColor: Colors.white,
        toastLength: Toast.LENGTH_SHORT,
        timeInSecForIosWeb: 2
    );
  }

}