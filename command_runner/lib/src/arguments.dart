import 'dart:async';
import 'dart:collection';
import 'command_runner_base.dart';

enum OptionType {
  flag, option
}

/*
In Dart, an abstract class is a class that cannot be instantiated                     directly (calling CliElement() causes a compile-time error).                     Instead, it serves as a blueprint or contract that other classes extend.

Dalam Dart, abstract class (kelas abstrak) adalah sebuah class yang tidak bisa dibuat objeknya secara langsung (cannot be instantiated directly).

Abstract class biasanya digunakan sebagai blueprint (cetakan) atau kontrak yang menjadi dasar bagi class lain.

Class lain dapat menggunakan extends untuk mewarisi abstract class tersebut.
*/
abstract class CliElement {
  String get name;
  String? get help;

  // In the case of flags, the default value is a bool.
  // In other options and commands, the default value is a String.
  // NB: flags are just Option objects that don't take arguments
  Object? get defaultValue;
  Object? get valueHelp;

  String get usage;
}

// The extends keyword establishes an inheritance relationship where Option becomes a subtype of CliElement. In Dart, every field has an implicit getter. Declaring @override final String name; satisfies the abstract getter String get name; declared in CliElement. The abbr and type fields remain specific to Option.
class Option extends CliElement{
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
  
  @override
  final String name;
  final OptionType type;

  @override
  final String? help;
  final String? abbr;

  @override
  final Object? defaultValue;

  @override
  final String? valueHelp;
  

/*
  // Variables that store the object's data. Declaring them as final ensures they cannot change after creation.
  final String name;
  final OptionType type;
  // Nullable types (String?, Object?): The question mark ? indicates that a field is optional and can hold null. When callers omit help or abbr, they default to null.
  final String? help;
  final String? abbr;
  final Object? defaultValue;
  final String? valueHelp;
*/
  @override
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

abstract class Command extends CliElement {
    @override
    String get name;
    String get description;
    bool get requiresArgument => false;

    // late CommandRunner runner;: A command needs a reference to the CommandRunner executing it, so it can access global runner state. The late keyword promises Dart that this non-nullable variable is assigned before reading it (when registered with command.runner = this;).
    late CommandRunner runner;

    @override
    String? help;

    @override
    String? defaultValue;

    @override
    String? valueHelp;

    final List<Option> _options = [];

    UnmodifiableSetView<Option> get options =>
      UnmodifiableSetView(_options.toSet());

    void addFlag(
      String name, {
      String? help,
      String? abbr,
      String? valueHelp,
    }) {
      _options.add(
        Option(
          name, 
          help: help,
          abbr: abbr,
          defaultValue: false,
          valueHelp: valueHelp,
          type: OptionType.flag,
        ),
      );
    }

    void addOptin(
      String name, {
      String? help,
      String? abbr,
      String? defaultValue,
      String? valueHelp,
    }) {
      _options.add(
        Option(
          name,
          help:help,
          abbr:abbr,
          defaultValue: defaultValue,
          valueHelp: valueHelp,
          type: OptionType.option,
        ),
      );
    }

    FutureOr<Object?> run(ArgResults args);

    @override
    String get usage {
      return '$name: $description';
    }
}