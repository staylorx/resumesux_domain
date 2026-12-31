## Unreleased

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

- Big refactor

## 1.0.0

- Initial version.
