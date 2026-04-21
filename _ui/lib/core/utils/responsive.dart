import 'package:flutter/widgets.dart';

extension ResponsiveContext on BuildContext {
  bool get isTablet => MediaQuery.of(this).size.width >= 900;
  bool get isLargePhone => MediaQuery.of(this).size.width >= 600;
}
