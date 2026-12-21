# Security

Fork Engine is a memory scanner and debugger. Antivirus products often
flag tools in this category because the same techniques are used by
malware; a detection alone does not mean a release is infected.

Before running a download, verify it:

1. Download only from this repository's Releases page.
2. Check the installer against `SHA256SUMS.txt` from the same release.
3. Releases carry GitHub build provenance attestation; verify with
   `gh attestation verify <installer> --repo AzeoLXC/fork-engine`.

Report a suspected compromised release, a vulnerability in Fork Engine
itself, or a false-positive pattern through GitHub Issues. Do not
attach cheat tables or binaries from unknown sources.
