# Release checklist

Maintainer steps for publishing a PhoneDockAgent release. CI builds and tests both agents
(`app/.github/workflows/ios.yml`, `agent/.github/workflows/ci.yml`), but packaging, tagging and
publishing stay manual. No signing or notarization yet.

## 1. Build

Builds are unsigned (macOS gets an ad-hoc signature only) and are produced from the source repo,
then copied into this repository under `releases/`.

### macOS

```sh
cd /path/to/phonedock/agent
mac/scripts/build-app.sh
```

Output: `mac/dist/PhoneDockAgent.app` and `mac/dist/PhoneDockAgent-0.1.0-macOS.zip`.

The script hardcodes `VERSION=0.1.0` (zip name and `CFBundleShortVersionString`). For a different
version, update `VERSION` in `mac/scripts/build-app.sh` first.

### Windows

Requires the .NET 8 SDK (Windows, or macOS with cross-targeting enabled by the script).

```powershell
cd agent\windows
pwsh -File scripts\publish.ps1 -Version X.Y.Z
```

Output: `windows/dist/PhoneDockAgent-Windows-vX.Y.Z.zip` containing `PhoneDockAgent.exe`
(self-contained, single-file, win-x64), `editor\`, `README.md` and an internal `SHA256SUMS.txt`
with the hash of the exe. The zip itself is not signed.

Optional `OutputDirectory` parameter:

```powershell
pwsh -File scripts\publish.ps1 -Version X.Y.Z -OutputDirectory C:\builds
```

## 2. Stage and checksum

From the root of this (`download`) repository, with both archives copied in:

```sh
mkdir -p releases/vX.Y.Z
cp /path/to/phonedock/agent/mac/dist/PhoneDockAgent-0.1.0-macOS.zip \
   releases/vX.Y.Z/PhoneDockAgent-macOS-vX.Y.Z.zip
cp /path/to/phonedock/agent/windows/dist/PhoneDockAgent-Windows-vX.Y.Z.zip \
   releases/vX.Y.Z/
scripts/checksums.sh releases/vX.Y.Z/PhoneDockAgent-*
scripts/verify.sh releases/vX.Y.Z
```

- [ ] `verify.sh` prints only `OK` lines.
- [ ] Every archive is listed once in `SHA256SUMS.txt`.
- [ ] Commit `releases/vX.Y.Z/SHA256SUMS.txt` only; archives stay untracked (`.gitignore`).
- [ ] Smoke test both builds: launch, pair with the iOS app, confirm widgets get data and actions run.
- [ ] The macOS zip contains `PhoneDockAgent.app`; the Windows zip contains `PhoneDockAgent.exe`,
      `editor\`, `README.md` and `SHA256SUMS.txt`.

## 3. Publish

Tag and release from this repository. Nothing below is run by CI.

```sh
git tag -a vX.Y.Z -m "PhoneDockAgent vX.Y.Z"
git push origin vX.Y.Z
gh release create vX.Y.Z \
  --title "PhoneDockAgent vX.Y.Z" \
  --notes-file /path/to/release-notes.md \
  releases/vX.Y.Z/PhoneDockAgent-macOS-vX.Y.Z.zip \
  releases/vX.Y.Z/PhoneDockAgent-Windows-vX.Y.Z.zip \
  releases/vX.Y.Z/SHA256SUMS.txt
```

- [ ] Release notes state the version, supported OS versions, and that builds are unsigned.
- [ ] Release page shows every asset plus `SHA256SUMS.txt`.
- [ ] Download the assets from the public release page into an empty directory, run
      `scripts/verify.sh`, hashes match.
- [ ] Install the downloaded artifacts on macOS 13 and Windows 10 build 19041 (or later) and pair
      with the app.
- [ ] Update the download link on the site (`phonedock-site`).

## When signing is available

- [ ] macOS: Developer ID signature, notarization, stapled ticket; `spctl -a -vvv` accepts the app.
- [ ] Windows: Authenticode signature.
- [ ] Remove the unsigned-build warnings from `README.md` (per platform if only one is signed).
- [ ] Add signing steps to `mac/scripts/build-app.sh` and `windows/scripts/publish.ps1`.
