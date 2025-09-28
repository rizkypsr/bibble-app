import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class CustomToast {
  void successToast({required BuildContext context, required String title, Alignment alignment = Alignment.bottomCenter}) {
    final ShadThemeData theme = ShadTheme.of(context);

    ShadToaster.of(context).show(
      ShadToast(
        backgroundColor: theme.colorScheme.secondary,
        title: Text(
          title,
          style: theme.textTheme.p.copyWith(color: Colors.white),
        ),
        action: ShadButton.ghost(
          hoverBackgroundColor: Colors.transparent,
          child: Icon(Icons.close, color: Colors.white, size: 25),
          onPressed: () => ShadToaster.of(context).hide(),
        ),
        alignment: alignment,
      ),
    );
  }
}
