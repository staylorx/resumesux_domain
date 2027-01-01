// memory-bank contract gate — bible §1.6, §2.8, §9.12.
// The memory-bank files are prose for the next reader; the authorities are the
// filesystem (every path they name). A stale memory-bank that cites files
// from another package is worse than none, so a path claim that stops
// resolving turns this red instead of leaving a plausible lie in the docs.

import 'dart:io';

import 'package:test/test.dart';

void main() {
  final memoryBank = Directory('memory-bank');

  test(
    'Given the memory-bank directory, When listed, Then it holds markdown files',
    () {
      final files = memoryBank
          .listSync()
          .whereType<File>()
          .where((file) => file.path.endsWith('.md'))
          .toList();

      expect(
        files,
        isNotEmpty,
        reason: 'a scanner that found no memory-bank files proves nothing',
      );
    },
  );

  test(
    'Given every memory-bank file, When path claims are checked, Then each resolves in the repo',
    () {
      final files = memoryBank
          .listSync()
          .whereType<File>()
          .where((file) => file.path.endsWith('.md'))
          .toList();
      final claims = <String>{};
      for (final file in files) {
        claims.addAll(_pathClaims(file.readAsStringSync()));
      }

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
}

/// Path-shaped tokens in [markdown] — backticked spans and fenced code lines
/// that look like a repo-relative file or directory path.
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
