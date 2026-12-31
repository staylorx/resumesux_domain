import 'dart:io';

import 'package:dart_arch_test/dart_arch_test.dart';
import 'package:test/test.dart';

/// dart-flutter-bible §2.9 boundary gate, single-package (Topology C) repo.
/// The graph is built from the package root (Directory.current); analyzer
/// URIs carry no `lib/` segment, so selectors are keyed on `src/**` and on
/// the barrel's own file name.
///
/// Rules enforced:
///   1. the graph is populated (a builder that scanned nothing is vacuous);
///   2. production code is free of dependency cycles;
///   3. the front door stays closed: no `lib/src/` library may import the
///      public barrel (`resumesux_domain.dart`) — that re-enters the package
///      through its own facade.
void main() {
  late DependencyGraph graph;

  setUpAll(() async {
    graph = await Collector.buildGraph(Directory.current.path);
  });

  test('production graph is populated (non-empty guard)', () {
    final src = Collector.allLibraries(
      graph,
    ).where((u) => u.startsWith('package:resumesux_domain/src/'));
    expect(
      src.length,
      greaterThanOrEqualTo(20),
      reason: 'a graph builder that scanned nothing passes vacuously',
    );
  });

  test('production code has no dependency cycles', () {
    shouldBeFreeOfCycles(allFiles(), graph);
  });

  test('no src library imports the public barrel (front-door closed)', () {
    shouldNotDependOn(
      filesMatching('src/**'),
      filesMatching('resumesux_domain.dart'),
      graph,
    );
  });
}
