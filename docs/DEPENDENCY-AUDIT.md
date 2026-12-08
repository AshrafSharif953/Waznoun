# Dependency audit: what was run, what it found, and where the shipped audit lives

Two artifacts belong to every build: a list of the packages inside it (the software bill of materials),
and the result of checking that list against the published vulnerability databases.

## Software bill of materials

    python scripts/sbom.py dist/sbom.cdx.json

The file is CycloneDX 1.5, written from the distributions actually installed on the machine that builds
the installer, with each package's version and licence. Nothing is fetched from the network, so the file
describes that machine exactly. The file the 0.70.32 build job wrote held 59 components, and it
names the version of every package in the bundle, `pillow` included.

## The audit

    python -m pip_audit -r requirements.txt --format json -o pip-audit.json

`pip-audit` resolves `requirements.txt` the way `pip` would and checks every resolved package against the
Python Packaging Advisory Database and OSV.

Result of the run on 8 December 2026, on the Linux build machine with Python 3.10.12:

| | |
| --- | --- |
| Packages resolved | 61 |
| Packages with a known advisory | 1 |
| The one package | `pillow` 12.3.0: 42 findings from `pip-audit` (62 records in OSV) |

That is not a count of problems in the shipped build, and it must not be read as one. `pillow` 12.3.0
is what a **Python 3.10** machine resolves, because the fixed release cannot be installed there.
`requirements.txt` carries two lines for exactly this reason:

- on 3.11 and newer, `pillow>=13.0.0,<14` applies, and that is what the Windows installer is built
  with (the build machine runs Python 3.13);
- on 3.10, `pillow>=12.3.0,<13` applies, and that machine ends up on a release the database still
  lists.

Asked about the version that actually ships, the same database answers with nothing: an OSV query for
`pillow` 13.0.0 on 8 December 2026 returned **zero** advisories.

Stated plainly:

- **Advisories against the `pillow` inside the release: zero.**
- **Advisories against the older `pillow` a Python 3.10 machine installs: 42 findings (62 OSV records).**

The evidence for the shipped set is the build's own `sbom.cdx.json` (which names the exact `pillow`
version in the bundle) and `pip-audit.json` from the same machine; both are attached to every release.
If a future build's SBOM ever shows a different `pillow`, the audit file next to that release is the one
that counts, not this page.

One consequence worth saying out loud: a **source** install on Python 3.10 gets the affected `pillow`.
The installer is not affected, and Python 3.11 or newer is what a source install should use.

The other 60 packages resolved clean on the machine above.

## Result on the build machine, which is the set that ships

Same two commands, run by the build job on the Windows machine that makes the installer (Python 3.13.2,
pandas 3.1.2), 8 December 2026:

| | |
| --- | --- |
| Packages resolved by `pip-audit` | 51 |
| Packages with a known advisory | 0 |
| `pillow` inside the bundle (from the SBOM) | 13.0.0 |
| Components in the SBOM | 59 |

So the set inside 0.70.32 audits clean, and the `pillow` in it is the version the database answers
nothing about. `pip-audit.json` and `sbom.cdx.json` from that run are attached to the release.

## What is not covered

- A vulnerability published after the build is not in the build's audit. The file is a snapshot with a
  date on it, not a standing promise.
- The audit covers Python packages. The Windows installer, the ODBC driver a user may add for SQL
  Server, and the operating system are outside it.
- `pip-audit` reports advisories, not exploits. A listed advisory on a package whose affected code path
  the app never calls is still listed, because this page does not grade them.
