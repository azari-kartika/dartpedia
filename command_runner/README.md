<!--
This README describes the package. If you publish this package to pub.dev,
this README's contents appear on the landing page for your package.

For information about how to write a good package README, see the guide for
[writing package pages](https://dart.dev/tools/pub/writing-package-pages).

For general information about developing packages, see the Dart guide for
[creating packages](https://dart.dev/tools/pub/create-packages)
and the Flutter guide for
[developing packages and plugins](https://flutter.dev/to/develop-packages).
-->

TODO: Put a short description of the package here that helps potential users
know whether this package might be useful for them.

## Features

TODO: List what your package can do. Maybe include images, gifs, or videos.

## Getting started

TODO: List prerequisites and provide or point to information on how to
start using the package.

## Usage

TODO: Include short and useful examples for package users. Add longer examples
to `/example` folder.

```dart
const like = 'sample';
```

## Additional information

TODO: Tell users more about the package: where to find more information, how to
contribute to the package, how to file issues, what response they can expect
from the package authors, and more.

## My Notes
Dalam project ini, command_runner adalah package Dart lokal yang dibuat sendiri, bukan bawaan Dart.

Fungsinya command_runner:
- Membaca argumen dari terminal, misalnya dart run dartpedia search flutter.
- Mencocokkan argumen dengan perintah yang terdaftar, misalnya search atau help.
- Menjalankan kode untuk perintah tersebut.
- Mengurus opsi/flag (--verbose, -h) dan menampilkan bantuan.

Kenapa dipisah jadi package sendiri? Supaya bisa dipakai ulang di aplikasi CLI lain, dan supaya belajar cara membuat dan memakai package lokal lewat pubspec.yaml, misalnya:
dependencies:
  command_runner:
    path: ../command_runner

Struktur foldernya mengikuti template package Dart standar:
- lib/command_runner.dart: file publik yang meng-export isi package.
- lib/src/command_runner_base.dart: kode implementasinya.
- example/ dan test/: contoh pemakaian dan unit test.

Catatan: Dart juga punya class CommandRunner di package resmi args (https://pub.dev/packages/args) dengan fungsi serupa. Di tutorial ini sengaja membuat versi sendiri untuk belajar konsepnya.