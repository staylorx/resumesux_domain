# ResumesUX Domain

`resumesux_domain` — domain entities, value objects, enums and document types
for resume and job-application management. Pure Dart (no Flutter SDK
dependency), framework-agnostic, and consumed as a pinned git dependency by the
ResumesUX application. This is a private package: `pubspec.yaml` sets
`publish_to: none`, so it is not published to pub.dev.

[![License](https://img.shields.io/badge/license-Apache%202.0-green.svg)](LICENSE)

## Getting started

Add the package as a git dependency in the consumer's `pubspec.yaml`, then
fetch dependencies and run the gates:

```yaml
dependencies:
  resumesux_domain:
    git:
      url: https://github.com/staylorx/resumesux_domain.git
      ref: main
```

```bash
dart pub get
dart run melos run analyze
dart run melos run test
```

The task names are the `melos:` scripts in `pubspec.yaml`: `analyze` runs
`dart analyze --fatal-infos --fatal-warnings`, and `test` runs `dart test`.

## Usage

Import the package in your Dart code:

```dart
import 'package:resumesux_domain/resumesux_domain.dart';
```

Create an applicant with a gig and an asset:

```dart
final applicant = Applicant(
  name: 'John Doe',
  email: 'john.doe@example.com',
  phone: '+1-555-0123',
  linkedin: 'https://linkedin.com/in/johndoe',
  gigs: [
    Gig(
      title: 'Software Engineer',
      concern: Concern(name: 'Tech Corp', location: 'Denver, CO'),
      location: 'Denver, CO',
      dates: '2020 - 2023',
      achievements: ['Developed mobile applications using Flutter'],
    ),
  ],
  assets: [
    Asset(content: 'B.Sc. Computer Science', tags: Tags({'education'})),
  ],
);
```

Create a resume:

```dart
final resume = Resume(
  content: '# John Doe\n\nExperienced software engineer...',
  contentType: 'text/markdown',
);
```

## API Overview

### Core Entities

- **`Applicant`**: Job applicant with personal info, experience, and assets
- **`Resume`**: Resume document content
- **`JobReq`**: Job requirement details
- **`Application`**: Complete job application
- **`CoverLetter`**: Cover letter content
- **`Feedback`**: Application feedback
- **`Gig`**: Work experience entry
- **`Asset`**: Additional applicant assets
- **`Config`**: Application configuration
- **`AiProvider`**: AI provider information
- **`AiResponse`**: AI service responses
- **`Concern`**: Job matching criteria

### Value Objects

- **`Address`**: Structured address
- **`AiModel`**: AI model specifications
- **`Tags`**: Categorization tags
- **`Handles`**: Unique entity identifiers (ApplicantHandle, ApplicationHandle, etc.)

### Enums

- **`FolderField`**: Folder organization fields

### Base Classes

- **`Document`**: Abstract base for document types

## Testing

Unit tests cover every type exported by `lib/resumesux_domain.dart`, with test
files mirroring `lib/src/`. The boundary gate in `test/architecture_test.dart`
enforces a populated, cycle-free production graph and a closed front door.

```bash
dart test
```

## Docs

- Local wiring, layer notes, and gates: [AGENTS.md](AGENTS.md)
- Open work: the [backlog board](backlog/) (`backlog task list`)

## License

This project is licensed under the Apache License 2.0 - see the [LICENSE](LICENSE) file for details.
