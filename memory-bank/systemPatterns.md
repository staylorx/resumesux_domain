# System Patterns

This file documents the recurring patterns used in the code present in this
repository.

## Layering

Production code lives under `lib/src/` in one folder per concern:
`lib/src/business/`, `lib/src/docs/`, `lib/src/aigen/`, `lib/src/config/`,
`lib/src/value_objects/`, `lib/src/value_objects/handles/`,
`lib/src/enums/`. Everything is re-exported through the one barrel
`lib/resumesux_domain.dart`. No `lib/src/` library imports the barrel — the
boundary gate in `test/architecture_test.dart` enforces a populated, cycle-free
dependency graph and that closed front door.

Dependencies point inward only: entities and value objects import only
`equatable` and each other; nothing here imports the application package, a
framework, `dart:io`, or `dart:async`.

## Immutability and equality

Every entity and value object is immutable and uses the `Equatable` mixin,
declaring `props` over every field it stores:

- `Applicant`, `Application`, `JobReq`, `Gig`, `Asset`, `Config`, `AiProvider`,
  `AiModel`, `Concern`, `Address`, `Tags`, and the five handles all list every
  declared field in `props`, so two instances differing in any stored field
  compare unequal.
- The `Document` subclasses (`JobReq`, `Resume`, `CoverLetter`, `Feedback`,
  `AiResponse`) keep `createdAt`/`updatedAt` out of `props`: timestamps are
  provenance metadata, not identity. That decision is recorded in `CHANGELOG.md`.

`copyWith` returns a new instance with the named fields replaced (`??` against
the current value). `Application.copyWith` preserves both timestamps unless
passed explicitly; the `Document` subclasses preserve `createdAt` and stamp a
fresh `updatedAt` when copying content. Constructors are `const` wherever the
fields allow it.

## Value objects and handles

- `Address`, `Concern`, `Tags`, and the `*Handle` classes are small immutable
  wrappers with `Equatable` equality. `Tags` wraps an immutable `Set<String>`
  and offers `add`/`remove`/`contains` returning new instances.
- Each handle lives beside a `*WithHandle` pair (`ApplicantWithHandle`,
  `ApplicationWithHandle`, `AssetWithHandle`, `GigWithHandle`,
  `JobReqWithHandle`) that pairs the handle with the entity it references.

## Configuration and AI types

`Config` carries output settings, folder ordering (`FolderField`), the
`Applicant`, and the list of `AiProvider`s; an `AiProvider` carries its URL, key,
models, optional default model and settings; an `AiModel` carries its name,
default flag and settings. These are pure configuration/data types — this
package performs no AI calls and stores nothing.

## Error style

The package holds pure data: entities and value objects do not throw and there
are no `Failure` types or functional error wrappers here. `AGENTS.md` declares
this layer's error style; error handling lives in the application layer.

## Gates and tests

- `test/architecture_test.dart` — the `dart_arch_test` boundary gate (graph
  populated, cycle-free, front door closed).
- `test/readme_contract_test.dart` — resolves the path, link and melos-script
  claims made by `README.md`.
- `test/memory_bank_contract_test.dart` — resolves the path claims made by the
  files in `memory-bank/`.
- `test/src/` mirrors `lib/src/` with one test file per exported type.
- Gates are the `melos:` scripts in `pubspec.yaml`: `dart run melos run analyze`
  (`dart analyze --fatal-infos --fatal-warnings`) and `dart run melos run test`.
  Lints come from `analysis_options.yaml` (`lints` recommended set plus
  `public_member_api_docs`, `always_declare_return_types`, `avoid_print`).
