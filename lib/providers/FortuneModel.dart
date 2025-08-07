import 'dart:math';
import 'package:flutter/material.dart';
class FortuneModel with ChangeNotifier{
   String _currentFortune="";
final _fortuneList = ["A bold beginning is half the battle",
                      "Great code springs from great collaboration",
                      "Happy coding ",
                      "May Allah Bless us and We will be able to do it!!!",
                      "A bug today keeps the progress away—squash it fast",
                      "Success is only a deploy away",
                      "Patience and persistence will bring the breakthrough.",
                      "You are about to unlock unexpected greatness.",
                      "Even the longest stack trace ends with a fix.",
                      "Your idea will inspire more than you think.",
                      "Teamwork makes the source code clean",
                      "One small commit can change the world"
                       ];
FortuneModel()
{
  _generateRandomFortune();
}
String get currentFortune=>_currentFortune;
void _generateRandomFortune(){
   var random = Random();
   int randNum = random.nextInt(_fortuneList.length);
   _currentFortune=_fortuneList[randNum];
   notifyListeners();
}
//function that will get from a private function "the fortunes"...

   void getNew()
   {
    _generateRandomFortune();
   }
}