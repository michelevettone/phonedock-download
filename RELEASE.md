# Release checklist

Maintainer steps for publishing a PhoneDockAgent release. Nothing here is automated yet.

## 1. Build

- [ ] Build the macOS agent (`agent/mac`), sign and notarize it if certificates are available.
- [ ] Build the Windows agent (`agent/windows`).
- [ ] Package as `PhoneDockAgent-macOS-vX.Y.Z.zip` and `PhoneDockAgent-Windows-vX.Y.Z.zip`. Optional `.dmg` / `.msi` follow the same `PhoneDockAgent-<platform>-vX.Y.Z.<ext>` naming.
- [ ] Smoke test both builds: launch, pair with the iOS app, confirm widgets get data and actions run.

## 2. Stage and checksum

```sh
mkdir -p releases/vX.Y.Z
cp /path/to/PhoneDockAgent-*-vX.Y.Z.* releases/vX.Y.Z/
scripts/checksums.sh releases/vX.Y.Z/PhoneDockAgent-*
scripts/verify.sh releases/vX.Y.Z
```

- [ ] `verify.sh` prints only `OK` lines.
- [ ] Every asset is listed once in `SHA256SUMS.txt`.
- [ ] Commit `releases/vX.Y.Z/SHA256SUMS.txt` only; archives stay untracked (`.gitignore`).

## 3. Publish

```sh
git tag vX.Y.Z
git push origin vX.Y.Z
gh release create vX.Y.Z \
  --title "PhoneDockAgent vX.Y.Z" \
  --notes-file /path/to/release-notes.md \
  releases/vX.Y.Z/PhoneDockAgent-macOS-vX.Y.Z.zip \
  releases/vX.Y.Z/PhoneDockAgent-Windows-vX.Y.Z.zip \
  releases/vX.Y.Z/SHA256SUMS.txt
```

- [ ] Release notes state the version, supported OS versions, and that builds are unsigned (until they are not).
- [ ] Release page shows every asset plus `SHA256SUMS.txt`.
- [ ] Download the assets from the public release page into an empty directory, run `scripts/verify.sh`, hashes match.
- [ ] Install the downloaded artifacts on macOS 13 and Windows 10 build 19041 (or later) and pair with the app.
- [ ] Update the download link on the site (`phonedock-site`).

## When signing is available

- [ ] macOS: Developer ID signature, notarization, stapled ticket; `spctl -a -vvv` accepts the app.
- [ ] Windows: Authenticode signature.
- [ ] Remove the unsigned-build warnings from `README.md` (per platform if only one is signed).
