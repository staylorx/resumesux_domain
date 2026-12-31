---
id: RSD-2
title: >-
  src/ libraries import the public barrel (closed front door violated in 9
  files)
status: To Do
assignee: []
created_date: '2026-12-31T17:27:04Z'
labels: []
dependencies: []
type: task
ordinal: 2000
workflow_history:
  - at: '2026-12-31T17:27:04Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Nine libraries under lib/src import the package barrel `package:resumesux_domain/resumesux_domain.dart` instead of their siblings: lib/src/business/{applicant,asset,gig,job_req}.dart and all five lib/src/value_objects/handles/*_handle.dart. The sibling repo resumesux_application treats the front door as closed (its AGENTS.md: no src/ library may import the barrel; `test/architecture_test.dart` enforces it with `dart_arch_test`). Replace those 9 imports with relative imports and add a boundary test so the pattern cannot come back.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 no file under lib/src imports package:resumesux_domain/resumesux_domain.dart (grep returns nothing)
- [ ] #2 a test under test/ fails if a lib/src library imports the barrel
- [ ] #3 `dart analyze` and `dart test` green
<!-- AC:END -->
