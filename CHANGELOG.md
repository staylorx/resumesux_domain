## Unreleased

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
