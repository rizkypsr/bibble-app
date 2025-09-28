import 'package:bible_app/component/app/help/help.dart';
import 'package:bible_app/constant/helper.dart';
import 'package:bible_app/layout/help_layout.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:url_launcher/url_launcher.dart';

Widget widgetCantAddWidget({required ShadThemeData theme}) {
  return HelpLayout(
    child: Column(
      spacing: 20,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('I cant add widgets on my lock screen', style: theme.textTheme.h3),
        Text(
          'On android, custom lock screen widgets are not supported. Only system widgets are allowed. Unfortunately this means, third-party apps, like ours cant add widgets there, however you can add our widgets at home screen. We are sorry for this, but this it is beyond our control.',
          textAlign: TextAlign.justify,
        ),
        needHelpButton(theme: theme),
      ],
    ),
  );
}

Widget widgetDontKnowHowToAddWidget({required ShadThemeData theme}) {
  return HelpLayout(
    child: Column(
      spacing: 20,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text('I dont know how to add widgets', style: theme.textTheme.h3),
        Text(
          'You can find information on how to add widgets to android phone by visiting the link below.',
          textAlign: TextAlign.justify,
        ),
        SupportGoogleCard(
          uri: Uri.parse('https://support.google.com/android/answer/9450271'),
        ),
        needHelpButton(theme: theme),
      ],
    ),
  );
}
