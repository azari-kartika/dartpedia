enum OptionType {
  flag, option
}

class Option {
  // Instantiates new Option objects. The this.name syntax is an initializing formal—a Dart shortcut that assigns the argument directly to the instance field before the constructor body runs.
  //  Named parameters ({required this.type}): Parameters inside curly braces {} are passed by name (for example, Option('verbose', type: OptionType.flag)). The required keyword makes the parameter mandatory.
  // Option(this.name, {required this.type});
  Option(
      this.name, {
      required this.type,
      this.help,
      this.abbr,
      this.defaultValue,
      this.valueHelp,
  });

  // Variables that store the object's data. Declaring them as final ensures they cannot change after creation.
  final String name;
  final OptionType type;
  // Nullable types (String?, Object?): The question mark ? indicates that a field is optional and can hold null. When callers omit help or abbr, they default to null.
  final String? help;
  final String? abbr;
  final Object? defaultValue;
  final String? valueHelp;

  String get usage {
    if (abbr != null) {
      return '-$abbr, --$name: $help';
    }

    return '--$name: $help';
  }
}

class ArgResults {
  String? command;
  String? commandArg;
  Map<Option, Object?>  options = {};

  // Returns true if the flag exists and is true.
  bool flag(String name) {
    // Method where() disini dipakai untuk menyaring data. option.type == OptionType.flag berarti hanya akan mengambil data yang opsinya merupakan type flag
    for (var option in options.keys.where(
      (option) => option.type == OptionType.flag,
    )) {
      if (option.name == name) {
        return options[option] as bool;
      }
    }
    return false;
  }

  bool hasOption(String name) {
    return options.keys.any((option) => option.name == name);
  }

  ({Option option, Object? input}) getOption(String name) {
    var mapEntry = options.entries.firstWhere(
      (entry) => entry.key.name == name || entry.key.abbr == name,
    );

    return (option: mapEntry.key, input: mapEntry.value);
  }
}