import 'package:bible_app/constant/helper.dart';
import 'package:flutter/material.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

Widget needHelpButton({required ShadThemeData theme}) {
  return Row(
    spacing: 5,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Container(
        padding: EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: theme.colorScheme.primary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(Icons.question_mark_rounded, color: Colors.white),
      ),
      Text(
        'I still need help',
        style: TextStyle(color: theme.colorScheme.primary),
      ),
    ],
  );
}

AppBar helpAppBar({required ShadThemeData theme}) {
  return AppBar(title: Text('Help'));
}


class SupportGoogleCard extends StatelessWidget {
  final Uri uri;

  const SupportGoogleCard({super.key, required this.uri});

  Future<void> _openSupport(BuildContext context) async {
    await launchUrlFunction(url: uri);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      clipBehavior: Clip.hardEdge,
      elevation: 4,
      child: InkWell(
        onTap: () => _openSupport(context),
        child: Container(
          decoration: BoxDecoration(
            color: theme.colorScheme.primary, // uses your theme primary color
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: theme.colorScheme.onPrimary.withOpacity(0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.support_agent_rounded,
                  color: theme.colorScheme.onPrimary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Google Support',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.colorScheme.onPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Get help from Google — support.google.com',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onPrimary.withOpacity(0.95),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Icon(Icons.open_in_new, color: theme.colorScheme.onPrimary),
            ],
          ),
        ),
      ),
    );
  }
}
