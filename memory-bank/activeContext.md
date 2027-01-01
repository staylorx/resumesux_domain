# Active Context

This file tracks the package's current status and active work.

## Current Status

`resumesux_domain` is a pure-Dart domain package at version 1.1.0
(`publish_to: none`, Apache 2.0 in `LICENSE`). It provides the immutable domain
types consumed by the ResumesUX application package: entities
(`lib/src/business/`), document types (`lib/src/docs/`), AI configuration types
(`lib/src/aigen/`), `Config` (`lib/src/config/`), value objects and handles
(`lib/src/value_objects/`), and the `FolderField` enum (`lib/src/enums/`), all
re-exported through `lib/resumesux_domain.dart`.

The package is layered under `resumesux_application`, pinned as a git
dependency by commit ref. It has no use cases, repositories, datasources,
storage, AI clients or integration tests — those live in the application
package.

## Recent Developments

- Unit tests now cover every public type exported by the barrel, with test
  files mirroring `lib/src/` under `test/src/`.
- Equality props were corrected so every stored field participates (timestamps
  remain excluded from `Document` subclass props by design), and
  `Application.copyWith` preserves timestamps on a no-op copy.
- `test/readme_contract_test.dart` pins the claims made by `README.md`;
  this rewrite added `test/memory_bank_contract_test.dart` to pin the path
  claims in `memory-bank/`.
- `memory-bank/` was rewritten to describe the repository as it actually is
  (RSD-8); the previous contents described a package with use cases, a Sembast
  data layer and integration tests that do not exist here.

## Active Work Items

- None open. Check the repo's `backlog/` board (`backlog task list`) for the
  live list of work.
