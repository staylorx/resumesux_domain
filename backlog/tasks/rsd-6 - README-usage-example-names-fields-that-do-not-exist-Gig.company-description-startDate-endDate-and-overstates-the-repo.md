---
id: RSD-6
title: >-
  README usage example names fields that do not exist
  (Gig.company/description/startDate/endDate) and overstates the repo
status: To Do
assignee: []
created_date: '2026-12-31T17:27:06Z'
labels: []
dependencies: []
type: docs
ordinal: 6000
workflow_history:
  - at: '2026-12-31T17:27:06Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
README.md 'Basic Example' constructs `Gig(title:, company:, description:, startDate: DateTime(...), endDate: DateTime(...))`; the real Gig (lib/src/business/gig.dart) takes concern, location, title, dates (String?), achievements. So the example does not compile. The same README says 'Unit tests are included for entities and value objects' (only Concern has tests), carries a pub.dev version badge while pubspec.yaml sets publish_to: none, and tells Dart users to run `flutter pub get` / `flutter test` for a pure-Dart package.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 the README usage example compiles against the real lib/ API
- [ ] #2 README claims match the repo (test coverage, publishing status, dart vs flutter commands)
- [ ] #3 `dart analyze` and `dart test` green
<!-- AC:END -->
