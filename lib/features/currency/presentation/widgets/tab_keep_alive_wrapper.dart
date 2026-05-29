import 'package:flutter/material.dart';

/// Keeps tab content in the widget tree when using [AutoTabsScaffold].
class TabKeepAliveWrapper extends StatefulWidget {
  const TabKeepAliveWrapper({super.key, required this.child});

  final Widget child;

  @override
  State<TabKeepAliveWrapper> createState() => _TabKeepAliveWrapperState();
}

class _TabKeepAliveWrapperState extends State<TabKeepAliveWrapper>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
