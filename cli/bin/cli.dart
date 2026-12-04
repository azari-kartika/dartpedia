// import 'package:cli/cli.dart' as cli;

// import 'dart:io';
// import 'package:http/http.dart' as http;
import 'package:command_runner/command_runner.dart';

void main() {
  final verboseOption = Option(
    'verbose',
    type:OptionType.flag,
    abbr: 'v',
    help: 'Display extra logging information.'
  );

  print('Defined option: ${verboseOption.name}');
  print('Usage: ${verboseOption.usage}');
}

/*
// Declaring main as async lets it use await. Because runner.run() returns a Future, awaiting it makes main explicitly wait for the runner's completion, ensuring clear logic order and improving error propagation.
void main(List<String> arguments) async {
  var runner = CommandRunner(); // creates an instance of the CommandRunner class from your new command_runner package.
  await runner.run(arguments); //calls the run method on the CommandRunner instance, passing in the command-line arguments.
}
*/

/*
// Nilai dari sebuah const nggak bisa diubah setelah nilainya ditentukan
const version = '3.14.0';
void main(List<String> arguments) {
  // print('Hello world: ${cli.calculate()}!');
  if(arguments.isEmpty || arguments.first == 'help') {
    printUsage();
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  // } else if (arguments.first == 'search') {
    // nilai final nggak bisa diubah. bedanya sama const -> nilai yang di assign ke const harus udah diketahui saat compile-time.
    // misal: 
    // final waktu = DateTime.now(); // Boleh
    // const waktu = DateTime.now(); // Error, karena nilainya baru diketahui ketika program berjalan, bukan saat compile-time.
    // arguments.sublist(1) -> ngambil semua yang ada di arguments dari mulai index ke 1
    // final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
    // searchWikipedia(inputArgs);
  } else if(arguments.first == 'wikipedia') {
    final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
    searchWikipedia(inputArgs); // Call searchWikipedia (no 'await' needed here for main)
  } else {
    printUsage(); // Catch all for any unrecognized command.
  }
}

// ?(nullable) berfungsi untuk membuat si arguments ini bisa bernilai null
// async: The function is now async. This is essential because it will call getWikipediaArticle, which is an async function itself and will need to await its result.
void searchWikipedia(List<String>? arguments) async {
  final String articleTitle; // . This allows static analysis to detect that articleTitle will be a String and won't be null.

  // Ketika arguments bernilai null, maka akan request ke user untuk input nilainya
  if(arguments == null || arguments.isEmpty) {
    print('Please provide and article title.');
    // Read input without the `?? ''` fallback.
    final inputFromStdin = stdin.readLineSync();
    if (inputFromStdin == null || inputFromStdin.isEmpty) {
      print('No article title provided. Exiting.');
      return; // Exit the function if there's no valid input.
    }
    articleTitle = inputFromStdin;
  } else {
    articleTitle = arguments.join(' ');
  }
  // print('Current article title: $articleTitle');
  print("Looking up articles about $articleTitle. Please wait");

  // print("Here ya go!");
  // print('(Pretend this is an article about "$articleTitle")');

  // Call the API and await the result.
  // await getWikipediaArticle(articleTitle): Because getWikipediaArticle is an async function, you need to await its result. This pauses the searchWikipedia function until the Future<String> returned by getWikipediaArticle resolves into a String containing the article's contents.
  var articleContent = await getWikipediaArticle(articleTitle);
  print(articleContent);
}

void printUsage() {
  print(
    "The following commands are valid: 'help', 'version', 'search <ARTICLE-TITLE>'"
  );
}

// Ini bagian asyncchronous
// The Future<String> return type indicates that this function will eventually produce a String result, but not immediately, because it's an asynchronous operation.
// The async keyword marks the function as asynchronous, allowing you to use await inside it.
Future<String> getWikipediaArticle(String articleTitle) async {
  final url = Uri.https(
    'en.wikipedia.org', 
    '/api/rest_v1/page/summary/$articleTitle',
  );

  final response = await http.get(url); // Make the HTTP request

  if(response.statusCode == 200) {
    return response.body; // return the body if successfull
  }

  // Return an error message if the request failed
  return 'Error: Failed to fetch article "$articleTitle". Status code: ${response.statusCode}';
}
*/