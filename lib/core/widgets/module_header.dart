import 'package:flutter/material.dart';
import 'primary_button.dart';

class ModuleHeader extends StatelessWidget {
  final String title;
  final String buttonTitle;
  final VoidCallback onAdd;
  final bool editMode;
  final ValueChanged<bool> onEditToggle;
  final Widget? extraWidget; // for dropdown / icon / filter

  const ModuleHeader({
    super.key,
    required this.title,
    required this.buttonTitle,
    required this.onAdd,
    required this.editMode,
    required this.onEditToggle,
    this.extraWidget,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 900;

        if (isMobile) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 16),

              PrimaryButton(
                title: buttonTitle,
                icon: Icons.add,
                isFullWidth: true,
                onPressed: onAdd,
              ),

              const SizedBox(height: 16),

              if (extraWidget != null) ...[
                extraWidget!,
                const SizedBox(height: 16),
              ],

              Row(
                children: [
                  const Text("Edit Mode"),
                  const SizedBox(width: 10),
                  Switch(value: editMode, onChanged: onEditToggle),
                ],
              ),
            ],
          );
        }

        // Desktop Layout
        return Row(
          children: [
            Text(title, style: Theme.of(context).textTheme.headlineSmall),
            const Spacer(),

            PrimaryButton(
              title: buttonTitle,
              icon: Icons.add,
              isFullWidth: false,
              onPressed: onAdd,
            ),

            if (extraWidget != null) ...[
              const SizedBox(width: 20),
              extraWidget!,
            ],

            const SizedBox(width: 20),

            Row(
              children: [
                const Text("Edit Mode"),
                const SizedBox(width: 8),
                Switch(value: editMode, onChanged: onEditToggle),
              ],
            ),
          ],
        );
      },
    );
  }
}
