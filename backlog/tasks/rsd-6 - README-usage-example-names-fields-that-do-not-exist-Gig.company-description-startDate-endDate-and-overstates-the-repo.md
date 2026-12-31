---
id: RSD-6
title: >-
  README usage example names fields that do not exist
  (Gig.company/description/startDate/endDate) and overstates the repo
status: Done
assignee: []
created_date: '2026-12-31T17:27:06Z'
updated_date: '2026-12-31T22:33:23Z'
field_updated_at:
  content: '2026-12-31T22:33:23.366Z'
  status: '2026-12-31T22:33:23.366Z'
labels: []
dependencies: []
modified_files:
  - README.md
  - test/readme_contract_test.dart
  - CHANGELOG.md
type: docs
ordinal: 6000
workflow_history:
  - at: '2026-12-31T17:27:06Z'
    status: To Do
  - at: '2026-12-31T22:33:23Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
README.md 'Basic Example' constructs `Gig(title:, company:, description:, startDate: DateTime(...), endDate: DateTime(...))`; the real Gig (lib/src/business/gig.dart) takes concern, location, title, dates (String?), achievements. So the example does not compile. The same README says 'Unit tests are included for entities and value objects' (only Concern has tests), carries a pub.dev version badge while pubspec.yaml sets publish_to: none, and tells Dart users to run `flutter pub get` / `flutter test` for a pure-Dart package.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 the README usage example compiles against the real lib/ API
- [x] #2 README claims match the repo (test coverage, publishing status, dart vs flutter commands)
- [x] #3 `dart analyze` and `dart test` green
<!-- AC:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
README usage example now constructs Gig with its real fields (concern, location, title, dates as String?, achievements) and compiles against the exported API. README claims corrected: pub.dev version badge removed (publish_to: none — private package consumed as a git dependency), dart pub get / dart test / melos run analyze|test replace Flutter commands, and test coverage is stated accurately (every exported type, tests mirroring lib/src/). Added test/readme_contract_test.dart (bible §1.6/§2.8/§9.12) pinning README links and path claims against the filesystem, melos task names against pubspec.yaml, and the package name; verified it fails on a broken link. Format 0 changed, melos analyze clean, 161 tests passed.
<!-- SECTION:NOTES:END -->

## Comments

<!-- COMMENTS:BEGIN -->
author: hermes1-job-card-t_9cabb848
created: 2026-12-31T22:33:21Z

---

Fixed in aba513b: README.md (real Gig/Applicant/Asset fields, removed pub.dev badge, Dart-only commands, accurate coverage claim) and new test/readme_contract_test.dart. Gate: dart format --output=none --set-exit-if-changed . -> 0 changed; dart run melos run analyze -> No issues found!; dart run melos run test -> 161 passed. Closed 2026-12-31.

---
<!-- COMMENTS:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
README usage example compiles against the real lib/ API, all README claims match the repo (publish_to: none, Dart commands, real melos scripts, coverage of every exported type), and a README contract gate now pins links, paths, task names and package name. Gate green: format 0 changed, analyze clean, 161 tests passed. publish_to: none and no release channel, so origin/main is the artifact.
<!-- SECTION:FINAL_SUMMARY:END -->
