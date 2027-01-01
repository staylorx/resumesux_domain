# Progress

This file tracks what is done and verified in this repository.

## State of the Package

- Domain-only package, version 1.1.0: 22 libraries under `lib/src/` plus the
  `lib/resumesux_domain.dart` barrel; one runtime dependency (`equatable`).
- `test/src/` mirrors `lib/src/` with a unit test file per exported type
  (entities, documents, AI config types, config, value objects, handles, enum).
- Boundary gate: `test/architecture_test.dart` verifies a populated,
  cycle-free production graph and that no `lib/src/` library imports the barrel.
- Contract gates: `test/readme_contract_test.dart` resolves `README.md` link,
  path and melos-script claims; `test/memory_bank_contract_test.dart` resolves
  every path named in `memory-bank/`.

## Recent Completed Work

- Closed the backlog items RSD-1 through RSD-8 (see `CHANGELOG.md` and the
  completed cards on the `backlog/` board): Equatable migration, closed front
  door, complete equality props, `copyWith` timestamp behaviour, unit coverage
  for every exported type, README accuracy plus its contract gate, pubspec /
  CHANGELOG version alignment, and this memory-bank rewrite.

## Out of Scope for This Repository

- Use cases, repository interfaces/implementations, datasources, a Sembast or
  any other data layer, an AI service client, and integration tests. These are
  not part of the domain package and are not present in this repo.
