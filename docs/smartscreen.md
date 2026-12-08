# Windows will warn on the first run, and why

Waznoun's installer is not signed with a paid code-signing certificate. Windows SmartScreen warns about any
download it has not seen often enough from a publisher it can recognise, and an unsigned program from a small
publisher always lands in that group. There is no free certificate that removes the warning. So the warning is
expected, and the honest thing is to tell you what it means and how to check the file yourself before you run it.

## What you will see

A blue window: **Windows protected your PC**, with the publisher shown as unknown. Behind it, **More info**, and
inside that, **Run anyway**. That is the whole path: More info, then Run anyway.

The warning is not a virus report. It says Windows does not recognise the publisher. It also does not prove the
file is safe: that is why the check below exists.

## Check the file before you run it

Every release publishes the SHA-256 of both files in its release notes. The SHA-256 is a fingerprint of the exact
bytes: if one byte differs, the fingerprint differs.

In Command Prompt, in the folder you downloaded to:

```
certutil -hashfile Waznoun-Setup-0.70.32.exe SHA256
```

Or in PowerShell:

```
Get-FileHash .\Waznoun-Setup-0.70.32.exe -Algorithm SHA256
```

Compare the line it prints with the line in the release notes, character by character. If they match, the file is
exactly the file that was built and published. If they do not match, do not run it: delete the file, download it
again from the releases page, and if it still does not match, report it.

## The fingerprints published so far

| release | file | bytes | SHA-256 |
| --- | --- | --- | --- |
| v0.70.32 | Waznoun-Setup-0.70.32.exe | 102,091,166 | `11266bb867c17df77491bae42eb33a04e5a0ce4bd55e54cc3f61117b9001bc21` |
| v0.70.32 | Waznoun-windows-0.70.32.zip | 140,347,022 | `8c745097a9359707d93f52fb733b77a108b77c2ce7679959c4ed6e17070a397b` |
| v0.70.31 | Waznoun-Setup-0.70.31.exe | 102,082,450 | `9c088037d0a345a9259de2565a25c58cd6d2c704a845380c905c1eaf3490edc4` |
| v0.70.31 | Waznoun-windows-0.70.31.zip | 140,339,756 | `287f5d773b8ce5fcac8731f1e9d16b6c87d2fffab603ba806c531bd89ab2c963` |
| v0.70.30 | Waznoun-Setup-0.70.30.exe | 101,948,281 | `6fc476b308fe44c6f7ed858a9cb3e532726fd6bc59c03402eece38e4fa6ee0bf` |
| v0.70.30 | Waznoun-windows-0.70.30.zip | 140,200,053 | `52fd82b41c22473df7e3a1b8acd8732d51e8d005e3c5f74db8660edacfefebb6` |
| v0.70.28 | Waznoun-Setup-0.70.28.exe | 101,939,671 | `d7bde38832ccef783e6d5e95dab122e4acbe3c71b123294d9a794cf2e5752b5e` |
| v0.70.28 | Waznoun-windows-0.70.28.zip | 140,188,521 | `d56d69daf34acb36544a13ee92485a31302dea345f5dd20fe3eb44dbdd9e3496` |

Each release's own notes carry its own fingerprints; the table above is a convenience, and the release notes are
the source.

## What signing would change, and what it would not

A paid certificate would replace the blue window with a publisher name, and would cost money every year. It would
not make the program's arithmetic right, and it would not remove the need to check a download. That is why the
money goes into the verification kit instead: small files with answers worked out by hand, so the arithmetic can
be checked without trusting the publisher.

## If Windows blocks it outright

On a managed work machine, a policy can block unsigned programs with no Run anyway button. That is the
organisation's rule, not a fault in the file. Ask the machine's administrator, or use the online build for a look
at the screens (it is not for real company data).
