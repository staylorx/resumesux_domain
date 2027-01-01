# Decision Log

This file records architectural decisions that shape the code in this
repository. Dates come from `CHANGELOG.md` and the `backlog/` board.

- **2026-12-31** — RSD-8: `memory-bank/` rewritten to describe only files under
  `lib/` and `test/`. The prior text was carried over from an earlier
  full-application version of this package and named use cases, repositories, a
  Sembast data layer and integration tests that do not exist here. A contract
  test (`test/memory_bank_contract_test.dart`) now resolves every path named in
  these files so they cannot drift silently again.

- **2026-12-31** — RSD-7: `pubspec.yaml` version restored to 1.1.0 to match the
  top `CHANGELOG.md` heading; the package stays `publish_to: none` and
  consumers pin a commit ref, not a published version.

- **2026-12-31** — RSD-4: `Application.copyWith` preserves `createdAt` and
  `updatedAt` unless passed explicitly (a no-op copy no longer stamps a fresh
  `updatedAt`). Timestamps are provenance metadata, not identity, so they are
  excluded from `props` across `Application` and the `Document` subclasses;
  `Document` subclass `copyWith` keeps `createdAt` and stamps `updatedAt` when
  content is copied. The unused `provider` parameter was dropped from
  `AiModel.copyWith`.

- **2026-12-31** — RSD-3: Equatable `props` lists every stored field for
  `Applicant`, `Gig`, `AiModel` and the other Equatable classes, so equality
  reflects the full state of each value.

- **2026-12-31** — RSD-2: the front door stays closed — every `lib/src/`
  library imports its siblings directly, never the `lib/resumesux_domain.dart`
  barrel — and the boundary gate enforces it.

- **2026-12-31** — RSD-1: entity and value-object classes use the `Equatable`
  mixin (no deprecated `EquatableMixin`); gates are the melos scripts in
  `pubspec.yaml` with `--fatal-infos --fatal-warnings`.

- **2026-02-20** — Scope decision (recorded in `CHANGELOG.md` under 1.1.0): the
  package was reduced to the domain layer only. Use cases, adapters, storage
  and AI integration live in the application package above it, so this repo
  carries no `Failure` types and no `fpdart` dependency; entities and value
  objects are pure immutable data that do not throw.
