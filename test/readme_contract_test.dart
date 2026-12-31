// README contract gate — bible §1.6, §2.8, §9.12.
// The ARTIFACT is a README (read by people); the AUTHORITIES are the filesystem
// (links and named paths), the `melos:` block (script names) and `pubspec.yaml`
// (`name:`). A README whose claims resolve cannot rot quietly — renaming a doc,
// a script or the package turns this red instead of leaving a plausible lie on
// the front door. Claims this gate cannot resolve (register, tone, publishing
// status) stay review items; they are NOT approximated here.

import 'dart:io';

import 'package:test/test.dart';

void main() {
  final readme = File('README.md');
  final pubspec = File('pubspec.yaml').readAsStringSync();

  test(
    'Given the README, When links and paths are checked, Then each exists',
    () {
      final text = readme.readAsStringSync();
      final claims = <String>[..._linkTargets(text), ..._pathClaims(text)];

      expect(
        claims,
        isNotEmpty,
        reason: 'a scanner that found nothing proves nothing',
      );

      final unresolved = <String>[
        for (final claim in claims)
          if (!FileSystemEntity.isFileSync(claim) &&
              !Directory(claim).existsSync())
            claim,
      ];

      expect(unresolved, isEmpty);
    },
  );

  test(
    'Given the melos block, When README task names are checked, Then each exists',
    () {
      final scripts = _melosScripts(pubspec);

      expect(scripts, isNotEmpty);

      final unknown = <String>[
        for (final name in _melosRunNames(readme.readAsStringSync()))
          if (!scripts.contains(name)) name,
      ];

      expect(unknown, isEmpty);
    },
  );

  test(
    'Given pubspec name, When README is checked, Then it names the package',
    () {
      final name = _packageName(pubspec);

      expect(readme.readAsStringSync(), contains(name));
    },
  );
}

/// Targets of inline markdown links — `[text](target)` — that point inside the
/// repo: absolute URLs, mail links and same-page anchors are not claims.
Iterable<String> _linkTargets(String markdown) sync* {
  for (final match in RegExp(r'\[[^\]]*\]\(([^)\s]+)\)').allMatches(markdown)) {
    final target = match.group(1)!.split('#').first;
    if (target.isEmpty || target.startsWith('http') || target.contains(':')) {
      continue;
    }
    yield target;
  }
}

/// Code spans and fenced lines shaped like a repo path — a filename, or
/// anything with a `/` in it. Prose and whole commands (`dart pub get`) do not
/// name a file and are not claims this gate can resolve.
Iterable<String> _pathClaims(String markdown) sync* {
  final tokens = <String>[
    for (final match in RegExp(r'`([^`\n]+)`').allMatches(markdown))
      match.group(1)!,
    ...RegExp(
      r'^```[^\n]*$([\s\S]*?)^```$',
      multiLine: true,
    ).allMatches(markdown).expand((m) => m.group(1)!.split('\n')),
  ];
  for (final token in tokens) {
    final candidate = token.trim();
    if (!candidate.contains(RegExp(r'[/.]')) || candidate.contains(' ')) {
      continue;
    }
    if (RegExp(
      r'^[\w.][\w./~-]*\.(md|yaml|yml|dart|sh|json|txt)$',
    ).hasMatch(candidate)) {
      yield candidate;
    } else if (RegExp(r'^[\w.][\w./~-]*/$').hasMatch(candidate)) {
      yield candidate; // a directory claim: `backlog/`
    }
  }
}

/// Script names under the root `pubspec.yaml`'s `melos:` → `scripts:` block.
Set<String> _melosScripts(String pubspec) {
  final names = <String>{};
  var inMelos = false;
  var inScripts = false;
  for (final line in pubspec.split('\n')) {
    if (line.startsWith('melos:')) {
      inMelos = true;
      continue;
    }
    if (!inMelos) {
      continue;
    }
    if (line.isNotEmpty && !line.startsWith(' ')) {
      break; // left the melos block
    }
    if (RegExp(r'^ {2}scripts:\s*$').hasMatch(line)) {
      inScripts = true;
      continue;
    }
    if (inScripts) {
      final key = RegExp(r'^ {4}([A-Za-z0-9:_-]+):').firstMatch(line);
      if (key != null) {
        names.add(key.group(1)!);
      }
    }
  }
  return names;
}

/// Every `<name>` named by a `melos run <name>` mention in [markdown].
Iterable<String> _melosRunNames(String markdown) sync* {
  for (final match in RegExp(
    r'melos run ([A-Za-z0-9:_-]+)',
  ).allMatches(markdown)) {
    yield match.group(1)!;
  }
}

/// The package name declared at the top of [pubspec].
String _packageName(String pubspec) {
  final match = RegExp(r'^name:\s*(\S+)', multiLine: true).firstMatch(pubspec);
  if (match == null) {
    fail('No name: in pubspec.yaml');
  }
  return match.group(1)!;
}
