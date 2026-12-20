# Contributing to OverSecurity

Thanks for helping improve OverSecurity.

## Before you start

- Search existing issues to avoid duplicates.
- Keep changes focused and explain the user benefit.
- Use Bash features supported by Termux.
- Do not add credential collection, stealth, unauthorized access, or destructive behavior.
- Never commit API tokens, passwords, private keys, or personal data.

## Shell guidelines

- Quote variables where practical.
- Check whether optional Android/Termux commands exist before calling them.
- Handle missing network access gracefully.
- Do not claim a scan is a malware verdict unless a real detection engine supports that claim.
- Do not delete or quarantine user files without an explicit, informed confirmation flow.

## Pull requests

1. Describe the problem and the proposed fix.
2. Include steps to reproduce and verify the change.
3. Run `bash -n` on changed shell scripts.
4. Keep README and version information in sync when appropriate.

Small, reviewable pull requests are easiest to maintain.
