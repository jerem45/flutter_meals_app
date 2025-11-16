import 'package:flutter/material.dart';

class FiltersOptions extends StatelessWidget {
  const FiltersOptions({
    super.key,
    required this.defaultValueOption,
    required this.onChangedOption,
    required this.title,
    required this.subtitle,
  });
  final String title;
  final String subtitle;
  final bool defaultValueOption;
  final Function(bool optionDefaultValue, bool optionNewtValue) onChangedOption;
  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      value: defaultValueOption,
      onChanged: (data) => onChangedOption(defaultValueOption, data),
      title: Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.labelMedium!.copyWith(color: Theme.of(context).colorScheme.onSurface),
      ),
      subtitle: Text(
        subtitle,
        style: Theme.of(
          context,
        ).textTheme.labelMedium!.copyWith(color: Theme.of(context).colorScheme.onSurface),
      ),
    );
  }
}
