import 'package:bible_app/page/splash.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Premium Header
Widget premiumHeader({
  required ShadThemeData theme,
  required BuildContext context,
}) {
  return Column(
    children: [
      Stack(
        children: [
          ShaderMask(
            shaderCallback: (Rect bounds) {
              return const LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Color.fromARGB(255, 27, 27, 27), Colors.transparent],
              ).createShader(bounds);
            },
            blendMode: BlendMode.darken,
            child: Image.asset(
              "assets/photo/premium_hero.jpeg",
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: EdgeInsets.only(top: 10, left: 10),
              child: InkWell(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => MyHomePage()),
                    (Route<dynamic> route) => false,
                  );
                }, // add action here
                child: const Icon(Icons.close, color: Colors.white, size: 35),
              ),
            ),
          ),
        ],
      ),

      const SizedBox(height: 16),
      Text(
        "Try Bible App Premium",
        style: theme.textTheme.h4.copyWith(
          color: theme.colorScheme.foreground,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 4),
      Text(
        "Access Unlimited Widgets and Journal",
        style: theme.textTheme.small.copyWith(color: theme.colorScheme.primary),
        textAlign: TextAlign.center,
      ),
    ],
  );
}

/// Premium Benefits
Widget premiumBenefits({required ShadThemeData theme}) {
  final List<String> benefits = [
    "Ad-Free Experience",
    "Multiple Bible Translation",
    "Unlimited Journal Entries",
    "Unlimited Chat",
    "Widgets",
  ];

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: benefits.map((text) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 2.0),
        child: Row(
          children: [
            Icon(
              Icons.check_circle,
              color: theme.colorScheme.primary,
              size: 24,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                text,
                style: theme.textTheme.small.copyWith(
                  color: theme.colorScheme.foreground,
                ),
              ),
            ),
          ],
        ),
      );
    }).toList(),
  );
}

Widget premiumFooterButton({
  required String title,
  required String description,
  required ShadThemeData theme,
  bool? isBadge = false,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: theme.colorScheme.card,
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: theme.textTheme.h3.copyWith(
                color: theme.colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            if (isBadge!) ShadBadge(child: Text('SAVE 73%')),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          description,
          style: theme.textTheme.small.copyWith(
            color: theme.colorScheme.foreground,
          ),
        ),
      ],
    ),
  );
}

class PremiumFooter extends StatefulWidget {
  final ShadThemeData theme;
  const PremiumFooter({super.key, required this.theme});

  @override
  State<PremiumFooter> createState() => _PremiumFooterState();
}

class _PremiumFooterState extends State<PremiumFooter> {
  String? selectedPlan; // "Monthly" or "Yearly"

  Widget premiumFooterButton({
    required String title,
    required String description,
    bool? isBadge = false,
  }) {
    final isSelected = selectedPlan == title;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedPlan = title;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? widget.theme.colorScheme.primary.withOpacity(0.2)
              : widget.theme.colorScheme.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? widget.theme.colorScheme.primary
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: widget.theme.textTheme.h3.copyWith(
                    color: widget.theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (isBadge!) ShadBadge(child: Text('SAVE 73%')),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              description,
              style: widget.theme.textTheme.small.copyWith(
                color: widget.theme.colorScheme.foreground,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        premiumFooterButton(
          title: 'Monthly',
          description: 'IDR 49,000 / month',
        ),
        premiumFooterButton(
          title: 'Yearly',
          description: 'IDR 159,000 / year',
          isBadge: true,
        ),

        // Continue Button
        ShadButton(
          onPressed: selectedPlan == null
              ? null
              : () {
                  // Do something with selectedPlan
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Selected: $selectedPlan")),
                  );
                },
          size: ShadButtonSize.lg,
          child: const Text("Continue"),
        ),
        const SizedBox(height: 12),

        // Terms
        Text(
          "Terms of Use & Privacy Policy. Recurring billing, cancel anytime...",
          style: widget.theme.textTheme.small.copyWith(
            color: widget.theme.colorScheme.mutedForeground,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
