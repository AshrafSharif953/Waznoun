# Security

The full security notes are in [docs/SECURITY.md](docs/SECURITY.md): what the app does with your data, what the saved project on disk is sealed with, what ships inside the installer, what is not protected, and what has not been tested. Nothing there is a certification.

## Reporting a vulnerability

Use **Report a vulnerability** on the Security tab: https://github.com/AshrafSharif953/Waznoun/security/advisories/new

That channel is private. It opens a draft advisory that only the maintainer can see, so a report does not have to be public before there is a fix.

If you cannot use that form, open an issue and say only that you have a security report and how to reach you. Do not put the details in the issue.

Please do not attach a real company file, a password, a database connection string or a saved project. A small made-up file that reproduces the problem is enough.

## What is in scope

- The Windows build published in Releases, and its installer.
- The saved project file, the backups the app exports, and the database connection settings.
- The online trial, which runs the app on a server and says so on the page.
- This website and the documentation.
