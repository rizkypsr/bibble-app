import 'package:bible_app/component/app/help/payments.dart';
import 'package:bible_app/component/app/profile/help.dart';
import 'package:bible_app/component/app/settings.dart';
import 'package:bible_app/layout/content_layout.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

class HelpPayments extends StatefulWidget {
  const HelpPayments({super.key});

  @override
  State<HelpPayments> createState() => _HelpPaymentsState();
}

class _HelpPaymentsState extends State<HelpPayments> {
  @override
  Widget build(BuildContext context) {
    final ShadThemeData theme = ShadTheme.of(context);

    return ContentLayout(
      appBar: helpAppBar(theme: theme),
      child: SingleChildScrollView(
        child: Column(
          spacing: 10,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            profileMenuCard(
              context,
              title: 'I paid and I dont have access to premium features',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        paymentNoPremiumFeature(),
                  ),
                );
              },
              isTransparent: true,
            ),
            profileMenuCard(
              context,
              title: 'I paid a different amount than what was displayed',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        paymentDifferentAmount(),
                  ),
                );
              },
              isTransparent: true,
            ),
            profileMenuCard(
              context,
              title: 'I want to cancel my subscription',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        paymentCancelSubscription(),
                  ),
                );
              },
              isTransparent: true,
            ),
            profileMenuCard(
              context,
              title: 'I want a refund',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        paymentRefund(),
                  ),
                );
              },
              isTransparent: true,
            ),
          ],
        ),
      ),
    );
  }
}
