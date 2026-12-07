# Static analysis — 7 December 2026

Run on the source of 0.70.5, on Linux, with the same Python and the same dependency versions the
Windows build ships (Python 3.11, pandas 3.1, Streamlit 1.6x).

## What was run

| Tool | Scope | Command |
|---|---|---|
| bandit 1.9 | `waznoun/`, `app.py` | `bandit -r waznoun app.py -q -f json` |
| ruff (default rules) | whole repo | `ruff check .` |
| pip-audit | the installed environment | `pip_audit --path <site-packages>` |

## Results

**bandit**: 86 findings before this pass (4 HIGH, 5 MEDIUM), **50 after, all LOW**, and every one of
them is in a reviewed category listed below. No HIGH or MEDIUM finding is left.

**pip-audit**: `No known vulnerabilities found` for the dependency set installed from
`requirements.txt` (plus the test tools) — the same set the exe is built with.

**ruff**: 365 findings. These are style and complexity rules (import order, `int()` on an int,
broad `except`, `!=` against itself used as a NaN check). Ruff is not a gate in this project yet;
none of its findings is a security issue, and the one that could hide a bug
(`waznoun/ui/preview.py:42`, an unused local) is left as it is on purpose rather than changed
blindly in UI code at the end of a release night.

## Fixed in this pass

| Where | What |
|---|---|
| `app.py`, `waznoun/store.py`, `waznoun/sources.py`, `waznoun/dbconnect.py` | SHA-1 is used only to derive a file name or an id, never for security; the calls now say so (`usedforsecurity=False`), so the analyser stops treating them as a weak security hash. The values stay the same, so saved projects and source ids are untouched. |
| `waznoun/loader.py` | An XML file that declares a DTD or an entity is now refused before parsing (`bad_xml`). That is the only way an XML document can make the parser expand data. Two tests hold it (`tests/test_xml_safety.py`), and a plain XML file still loads. |
| `waznoun/dbconnect.py` | `quote_table` doubles the dialect's own quote character inside each part of a table name, so a name cannot close the quoting and become a second statement. Tested. |
| `waznoun/llm.py`, `waznoun/opens.py` | The URL scheme is already checked before the request (`urlparse`, https/http only); the call is now marked for the analyser with the reason. |
| `waznoun/imports.py` | `schtasks` is called with a fixed tool name and arguments built in the code, not from a file; marked with the reason. |

## Reviewed and waived (all LOW)

- **B105 hardcoded password string (31)** — the i18n tables and UI labels: the word "password" as a
  label or a translation key, not a credential.
- **B110 / B112 try-except-pass / continue (16)** — deliberate best-effort paths (a font that may not
  exist, a keyring that may not be there, a network counter that must never crash the app).
- **B403 / B404 / B405 (3)** — importing `xml.sax.saxutils.escape` and `xml.etree.ElementTree`. The
  first is the escaper itself (used to escape text into the PDF), the second is the parser guarded by
  the DTD/entity refusal above.
- **scripts/** — the dev-only test runners write to `/tmp` and call `subprocess`; they are not part of
  the shipped program.

## What this does not cover

- **No SonarQube / SonarCloud run.** It needs a running server or a paid plan for a private
  repository, and the free local server needs more memory than this machine has (it ran out at 2 GB).
- **No dynamic analysis** (fuzzing, memory checking). The Windows CI job installs, starts and
  uninstalls the real build, which is behaviour evidence, not a security scan.
- **No penetration test.** The threat model in `docs/THREAT-MODEL.md` says what the local encryption
  does and does not protect against; this document is about code-level findings only.
