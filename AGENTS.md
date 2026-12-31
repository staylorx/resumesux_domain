# ResumesUX Domain

This package is built to the **taybiz/dart-flutter-bible** (private clone:
`C:/awork_local/mine/dart-flutter-bible`; the token-cheap ingest blob is
`docs/00-compact.md`). Read the doctrine **before** judging anything in this
repo. This file carries only this repo's local wiring — it never restates
bible rules (D.R.Y.: a second copy is a second truth).

Backlog, bugs and open questions: the repo's **`backlog/`** board (Backlog.md
task files, IDs `RSD-<n>`) — `backlog task list`, `backlog task view RSD-<n>`.
Read it first; it is the running list, not this file. There is no `BACKLOG.md`
at the root and none should be created.

## Layer & wiring

- Domain-layer package: entities (`lib/src/business/`), value objects
  (`lib/src/value_objects/`, handles under `handles/`), enums
  (`lib/src/enums/`), the document types + abstract `Document`
  (`lib/src/docs/`), AI config types (`lib/src/aigen/`), and `Config`
  (`lib/src/config/`). It is layered **under** `resumesux_application`, which
  consumes this repo as a pinned git dependency. Nothing here imports the
  application package or any platform/IO.
- Pure Dart, no Flutter SDK. One runtime dependency: `equatable`.
- One hand-written barrel: `lib/resumesux_domain.dart` (a `library;`
  re-export of `src/`). No `src/` library may import the barrel (front-door
  closed).
- `test/architecture_test.dart` is the `dart_arch_test` boundary gate (§2.9,
  single-package Topology C): the production graph is populated and
  cycle-free, and no `lib/src/` library imports the public barrel.
- Gates are the melos scripts in `pubspec.yaml`: `dart run melos run analyze`
  (`dart analyze --fatal-infos --fatal-warnings`) and `dart run melos run
  test`; `dart run melos run clean:deep` runs `tool/clean_deep.dart`, which
  removes generated artifact dirs (`dart_tool/`, `build/`, `.logs/`) only.
  There is no `verify` script — run analyze, then test.

## Error style (declared)

- This layer holds pure data: immutable entities and value objects using the
  `Equatable` mixin, `copyWith`, and `const` constructors where the fields
  allow. Entities and value objects do not throw.
- Error handling (functional `TaskEither<Failure, T>`, fpdart) lives in the
  application layer, not here — there are no `Failure` types in this package.

## Working agreement (velocity)

> If your work is all green — gate green, everything formatted, analyzed,
> coveraged, tested, CI'd to death, and good enough to tell the user you're
> done — then it's good enough to commit, push to main, and delete the branch.
> Do it without being asked. Don't leave a finished task sitting on a branch
> or in a dirty working tree waiting for permission. This repo will move to
> PRs eventually; for now the flow is direct-to-main. Velocity wins.
