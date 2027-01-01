# Product Context

This file provides a high-level overview of the package this repository ships.

`resumesux_domain` is the pure-Dart domain layer for ResumesUX, a resume and
job-application toolkit. It defines the immutable data types consumed by the
sibling application package, which pins this repo as a git dependency.

What lives here, under `lib/src/`:

- Entities (`lib/src/business/`): `Applicant`, `Application`, `Asset`, `Gig`,
  `JobReq`.
- Document types (`lib/src/docs/`): the abstract `Document` base plus `Resume`,
  `CoverLetter`, `Feedback`.
- AI configuration types (`lib/src/aigen/`): `AiProvider`, `AiModel`,
  `AiResponse`.
- Configuration (`lib/src/config/`): `Config`.
- Value objects (`lib/src/value_objects/`): `Address`, `Concern`, `Tags`, and
  the five `*Handle` identifiers with their `*WithHandle` pairs under
  `lib/src/value_objects/handles/`.
- Enums (`lib/src/enums/`): `FolderField`.

The single public entry point is the `lib/resumesux_domain.dart` barrel.

What explicitly does **not** live in this repo: use cases, repositories,
datasources, storage, HTTP/AI clients, and integration tests. Those belong to
the application package layered above this one; this package has one runtime
dependency (`equatable`) and no platform or IO code. The package is private
(`publish_to: none`) and licensed under Apache 2.0 (`LICENSE`).
