import 'package:flutter/material.dart';

extension NavigatorExtensions on BuildContext {
  /// Pops the current route off the navigator stack.
  void pop<T extends Object?>([T? result]) {
    Navigator.of(this).pop(result);
  }
}
