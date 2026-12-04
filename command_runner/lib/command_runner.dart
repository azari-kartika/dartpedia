/// A simple command runner to handle command-line arguments.
///
/// More extensive documentation for this library goes here.
library; // declares this file as a library, which defines the boundaries and public interface of a reusable unit of Dart code

// This export statement makes declarations in arguments.dart accessible to any package that imports package:command_runner/command_runner.dart
export 'src/arguments.dart';
// export 'src/command_runner_base.dart'; is a crucial line that makes declarations from command_runner_base.dart available to other packages that import the command_runner package. Without this export statement, the classes and functions within command_runner_base.dart would be private to the command_runner package, and you wouldn't be able to use them in your dartpedia application.
export 'src/command_runner_base.dart';

// TODO: Export any libraries intended for clients of this package.
