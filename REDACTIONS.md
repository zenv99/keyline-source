# Comment redactions in this repository

Each `v<version>-source` tag is a snapshot of the source used to build that KeyLine version. Before the snapshots were published, a few KeyLine-only comments were reworded. Code, strings, resources, and every copyright, license, and SPDX notice were left unchanged.

This file lists what was removed or reworded. It applies to every snapshot tag in this repository.

## What was not changed

- No copyright, license, or SPDX notice was removed or altered in any upstream SimpleX Chat file (`src/simplex-chat/`), or in `LICENSE` or `NOTICE.md`.
- No functional code, resource, or user-visible string was changed. Several trailing comments were reworded on otherwise identical statements (4 lines in this snapshot: a KeyLine render test, KeylineTabs.kt, and two lines in scripts/check-keyline-no-upstream-brand.py).
- `README.md` at the repository root (a KeyLine file, not an upstream file) was replaced by a short project readme. It still names the GNU AGPL v3.0 and credits SimpleX Chat Ltd.

## What was reworded (comments only)

About 54 KeyLine files, across the snapshots, had comment or documentation text edited:

- Internal review labels such as "14.1 Legal" were shortened to "Legal" or "Legal review" (the most common edit).
- a personal first name in comments was replaced with "owner" or "the owner's".
- A timezone label and one city-timezone name were dropped from comments. Dates themselves were kept.
- A note that said not to message other bots was dropped from a comment.
- An internal ticket number was dropped from four 2.2.11 comments (speaker button fix).

A small leftover of one timezone edit remains in a comment (`~ with` where a clock time had been). That text is comment-only and was not rewritten after publication.

Files that were only comments, and were never in the APK, include KeyLine unit tests and build-guard scripts. A few comments also sat in KeyLine additions under `src/simplex-chat/` (for example KeyLine tests and KeyLine strings.xml comments) and in comments inside a small number of modified SimpleX files (for example `SimpleXAPI.kt` and `CallSettings.kt`). In those SimpleX files, only the comment text changed.

## What was left out of the tree (not redacted in place)

These were never part of the shipped APK:

- `site/` — website files, including a mesh page and a video.
- `.github/workflows/` — CI. The workflows were not used to publish official releases. They only referenced signing secret *names* (not values). The documented and official build path is `BUILDING.md`, `scripts/keyline-build-reproducible.sh`, and `tools/patch-libsimplex.py`. See also `build-scripts/` on later tags for the box assemble wrapper actually used for 2.2.8, 2.2.9, 2.2.10 and 2.2.11.
- The signing key, `keys-local/`, and other secrets were never in these snapshots.
