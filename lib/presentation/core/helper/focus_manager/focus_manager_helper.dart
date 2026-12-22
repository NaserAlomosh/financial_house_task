import 'package:flutter/material.dart';

class FocusManagerHelper {
  FocusManagerHelper._();
  static void unfocus() {
    primaryFocus?.unfocus();
  }
}
