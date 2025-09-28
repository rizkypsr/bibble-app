import 'package:bible_app/component/app/help/help.dart';
import 'package:bible_app/layout/help_layout.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class HelpDetailPage extends StatelessWidget {
  final String title;
  final String description;
  final Uri uri;

  const HelpDetailPage({
    super.key,
    required this.title,
    required this.description,
    required this.uri,
  });

  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return HelpLayout(
      child: Column(
        spacing: 16,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.h3),
          // const SizedBox(height: 8),
          Text(description, style: theme.textTheme.p),
          // const SizedBox(height: 16),
          SupportGoogleCard(uri: uri),
          needHelpButton(theme: theme),
        ],
      ),
    );
  }
}

Widget paymentNoPremiumFeature() {
  return HelpDetailPage(
    title: "I paid but don’t have access to premium features",
    description:
        "If your payment was successful but premium features are still locked, "
        "please try restarting the app or checking your account subscription "
        "status. Sometimes it may take a few minutes for the purchase to sync.",
    uri: Uri.parse("https://support.google.com/googleplay/answer/2850369"),
  );
}

Widget paymentDifferentAmount() {
  return HelpDetailPage(
    title: "I paid a different amount than what was displayed",
    description:
        "If the amount charged is different from what was displayed, it may be "
        "due to taxes, currency conversion, or fees from your payment provider. "
        "Please review your payment receipt for details.",
    uri: Uri.parse("https://support.google.com/googleplay/answer/2850369"),
  );
}

Widget paymentCancelSubscription() {
  return HelpDetailPage(
    title: "I want to cancel my subscription",
    description:
        "You can cancel your subscription anytime from your Google Play account "
        "settings. After cancellation, you’ll still have access to premium "
        "features until the end of your current billing period.",
    uri: Uri.parse("https://support.google.com/googleplay/answer/7018481"),
  );
}

Widget paymentRefund() {
  return HelpDetailPage(
    title: "I want a refund",
    description:
        "If you believe you were charged by mistake or are unsatisfied with your purchase, "
        "you can request a refund through Google Play. Refund eligibility depends on "
        "Google’s refund policy and the time since your purchase.",
    uri: Uri.parse("https://support.google.com/googleplay/answer/2479637"),
  );
}
