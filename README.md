# Secure file

A short script that locks a file with a password, and unlocks it again. It uses GPG with AES-256 encryption.

## Use it

You need `gpg` installed.

Lock a file:

```bash
./secure_file.sh encrypt notes.txt
```

Unlock it:

```bash
./secure_file.sh decrypt notes.txt.gpg
```

Keep your password safe. Without it, the file cannot be unlocked.
