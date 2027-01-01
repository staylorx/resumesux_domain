## Unreleased

- Fixed: `memory-bank/` now describes the domain-only package that is actually
  in this repo (RSD-8). `memory-bank/activeContext.md`,
  `memory-bank/decisionLog.md`, `memory-bank/productContext.md`,
  `memory-bank/progress.md` and `memory-bank/systemPatterns.md` were rewritten
  against the current `lib/src/` tree and `test/` suite: the previous text
  carried over use cases, repository implementations, a Sembast data layer, AI
  service integration and integration tests from an earlier full-application
  version, none of which exist here. Added
  `test/memory_bank_contract_test.dart` (bible §1.6/§2.12) resolving every path
  claimed by a memory-bank file, so the same drift turns the gate red next
  time.
- Fixed: README usage example now compiles against the real API — `Gig`
  takes `concern`, `location`, `title`, `dates` (a `String?`), and
  `achievements`, not `company`/`description`/`startDate`/`endDate` (RSD-6).
  README claims now match the repo: pub.dev version badge dropped
  (`publish_to: none`), Dart commands instead of Flutter, test coverage
  stated as covering every exported type, and the gate commands name the
  repo's real melos scripts. Added `test/readme_contract_test.dart` (bible
  §1.6/§2.8/§9.12) pinning README links, path claims, melos task names, and
  the package name.
- Added: unit tests for every public type exported by
  `lib/resumesux_domain.dart` — `Config`, `Asset`, `JobReq`, the document types
  (`Document`, `Resume`, `CoverLetter`, `Feedback`, `AiResponse`), `AiProvider`,
  `Address`, `Tags`, the five handles and their `WithHandle` wrappers, and the
  `FolderField` enum — covering construction defaults, equality and `copyWith`
  where the type declares them. Test paths now mirror `lib/src/`
  (`business/`, `value_objects/`, `value_objects/handles/`, `docs/`,
  `aigen/`, `config/`, `enums/`); `concern_test.dart` and the existing
  entity tests moved out of `test/src/entities/`. 158 tests pass, up from 52.
- Fixed: `Application.copyWith()` no longer stamps a fresh `updatedAt` on a
  no-op copy — both timestamps are preserved unless passed explicitly.
  `Application.props` now excludes `createdAt`/`updatedAt` (provenance
  metadata, not identity), matching the `Document` subclasses, and documents
  that decision. The unused `AiProvider? provider` parameter on
  `AiModel.copyWith` was already removed in e5df881 (RSD-2). New tests in
  `test/src/entities/application_test.dart` and a no-op `copyWith` test in
  `test/src/aigen/ai_model_test.dart`.
- Fixed: Applicant, Gig, and AiModel equality now covers every stored field
  (`Applicant.props` adds preferredName, address, phone, linkedin, github,
  portfolio, gigs, assets; `Gig.props` adds concern, location, dates,
  achievements; `AiModel.props` adds isDefault, settings). Previously two
  Applicants differing only in gigs compared equal. Swept the other Equatable
  classes (`AiProvider`, `Config`, `Concern`, `Address`, `Tags`, handles) —
  each already listed every field it declares; the Document subclasses keep
  their shared timestamps out of props by design.

## 1.1.0

- Big refactor. Version origin: 3084178 (2026-01-11) added this heading and
  bumped `pubspec.yaml` to `1.1.0` in the same commit; the package version then
  ran 1.0.0 → 1.0.1 → 1.0.2 → 1.1.0 → 1.1.1 → 1.1.2 (a1d61f7). The 2026-02-20
  rewrite to the domain-only package (6f4179d) reset `pubspec.yaml` to `1.0.0`
  without changing this file; RSD-7 restores `version: 1.1.0` so pubspec and
  this top entry agree. `publish_to: none` and no tag exists — consumers pin a
  commit SHA.

## 1.0.0

- Initial version.
