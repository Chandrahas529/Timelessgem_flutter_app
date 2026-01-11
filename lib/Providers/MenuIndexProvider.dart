import 'package:flutter/cupertino.dart';

class Menuindexprovider extends ChangeNotifier{
  int _index = 0;
  int getIndex(){
    return _index;
  }
  void setIndex(int value){
    _index = value;
    notifyListeners();
  }
}