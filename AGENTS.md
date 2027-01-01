# Windows repair suite instructions

Start with the task a Windows user is trying to complete. Trace the launcher named in `README.md` to the selected batch or PowerShell script, then compare its prompts and outcome with `docs/TROUBLESHOOTING.md`. Keep diagnosis, repair and restore choices distinct in the launcher. Preserve current privilege checks and the user's opportunity to cancel.

There is no compilation step for a launcher-only change. Run `git diff --check`, then exercise the affected menu path in a disposable Windows VM. Use a snapshot before testing an action that writes system settings. Check the displayed prompt, cancel path, exit code and log. For a change to repair or restore behavior, capture the affected setting in the VM before and after repair and after restore. Include an unrelated setting in the check to catch overly broad restoration. Document the tested Windows version and privilege level.

Apply ESCAPE Genesis Gateway V11.1 and Genesis Harmonic Engine V10.1 by defining the expected Windows behavior, collecting the baseline and checking that same behavior after editing. Record the tested revision, entry point, VM results (PASS, FAIL or NOT_RUN), and the first remaining gap. Use redacted excerpts when a diagnostic log contains account names or filesystem paths.
