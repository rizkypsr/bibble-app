
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

AppBar helpAppBar({required ShadThemeData theme}){
  return AppBar(
    title: Text(
      'Help',
      style: theme.textTheme.h3,
    ),
  );
}