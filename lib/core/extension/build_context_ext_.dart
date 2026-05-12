import 'package:flutter/material.dart';

extension BuildcontextExt on BuildContext {
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
 
}
