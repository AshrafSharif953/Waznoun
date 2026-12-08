# What the encryption protects against, and what it does not

Saved work is sealed with AES-256-GCM. The key is derived per machine and per user, and an optional
passphrase adds a second factor. This page says plainly what that buys, because a lock described as
stronger than it is becomes a liability.

## Protected

| Situation | Covered |
| --- | --- |
| Someone copies `%LOCALAPPDATA%\Waznoun\projects` to another machine | Yes: the copy cannot be opened there |
| Another Windows user on the same machine opens the file | Yes: the key is bound to the user profile |
| A backup of the folder lands on a shared drive or a USB stick | Yes, the files inside are sealed |
| The file is opened in a text editor | Yes: names, prices and customers are not readable |
| A stolen laptop, powered off | Yes, if a passphrase is set; otherwise only as strong as the Windows login |

## Not protected

- **An unlocked, logged-in session.** Anything running as that user can read the saved work while it is
  open, because the app itself can. Encryption at rest is not protection from malware in the same session.
- **A passphrase the user writes on a sticky note.** Nothing in the app can fix that.
- **The exported PDF, Excel and the source file.** Exports are plain on purpose: they are meant to be
  sent to an accountant. Nothing here encrypts them.
- **The database password store.** It uses the operating system keychain; if the keychain is unlocked,
  the password is available to that user.
- **Anything typed into a screen the app shows on a shared display.**
- **Traffic to a database the user connects to.** It is the driver's own TLS; the app does not add a layer.
- **A machine that is already compromised.** If a keylogger or a memory reader is installed, no local
  encryption scheme survives.

## What would make it stronger, and what it would cost

- A passphrase that is required, not optional: safer, and it breaks the "just open it" experience.
- Sealing exports too: safer, and it stops the accountant opening them.
- Hardware-backed keys: needs a TPM path that only exists on Windows.
