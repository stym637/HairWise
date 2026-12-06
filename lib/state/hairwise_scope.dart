import 'package:flutter/widgets.dart';

import '../state/app_state.dart';

class HairWiseScope extends InheritedNotifier<HairWiseAppState> {
  const HairWiseScope({
    super.key,
    required HairWiseAppState state,
    required super.child,
  }) : super(notifier: state);

  static HairWiseAppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<HairWiseScope>();
    assert(scope != null, 'No HairWiseScope found in widget tree');
    return scope!.notifier!;
  }
}
