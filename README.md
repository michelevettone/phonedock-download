# PhoneDock downloads

PhoneDock is a native iOS/iPadOS dashboard for your desk. It pairs with **PhoneDockAgent**, a small desktop companion (macOS menu bar app, Windows tray app), over local HTTPS: the agent supplies data and runs the actions you configure, while layouts and widgets stay on the device.

This repository hosts only the **prebuilt PhoneDockAgent binaries and their checksums**. It contains no source code.

- Main project (source): <https://github.com/michelevettone/phonedock> — **private for now**, the link may not open until it is made public.
- Website source: <https://github.com/michelevettone/phonedock-site>

## Download

**No release has been published yet.** When one is, downloads will be on the Releases page:
<https://github.com/michelevettone/phonedock-download/releases>

| Platform | File | Notes |
| --- | --- | --- |
| macOS | `PhoneDockAgent-macOS-vX.Y.Z.zip` | a `.dmg` may be published when available |
| Windows | `PhoneDockAgent-Windows-vX.Y.Z.zip` | an `.msi` may be published when available |
| All | `SHA256SUMS.txt` | SHA-256 for every asset in the release |

Requirements:

- macOS 13 (Ventura) or later.
- Windows 10 version 2004 (build 19041) or later; Windows 11 is supported.
- The iOS/iPadOS app is a separate product and is not distributed in this repository.

## Verify the download

Every release ships a `SHA256SUMS.txt`. Check the archive before opening it.

macOS / Linux:

```sh
shasum -a 256 PhoneDockAgent-macOS-vX.Y.Z.zip
# or: sha256sum PhoneDockAgent-macOS-vX.Y.Z.zip
```

Windows (PowerShell):

```powershell
Get-FileHash .\PhoneDockAgent-Windows-vX.Y.Z.zip -Algorithm SHA256
```

Compare the printed hash with the line for that file in `SHA256SUMS.txt`. They must match exactly. If they do not, do not run the binary: delete it and open an issue in this repository.

Checksums are also committed under `releases/vX.Y.Z/SHA256SUMS.txt`, so you can compare the release asset against the versioned copy in git.

## Unsigned builds (Gatekeeper and SmartScreen)

PhoneDockAgent builds are **not signed or notarized** yet, so your OS will warn you when you run one. These instructions stay until signing is in place.

**macOS** — Gatekeeper blocks unsigned apps because Apple cannot check them:

1. Verify the SHA-256 first.
2. Right-click the app and choose **Open**, confirm **Open**; or allow it in **System Settings → Privacy & Security → Open Anyway**.
3. If the app was unzipped by a browser and is still blocked, remove the quarantine flag:

   ```sh
   xattr -dr com.apple.quarantine /path/to/PhoneDockAgent.app
   ```

**Windows** — SmartScreen shows "Windows protected your PC":

1. Verify the SHA-256 first.
2. Click **More info → Run anyway**.

Only bypass these warnings when the checksum matches and you trust the source. These prompts exist for good reason: unsigned builds have no verified publisher and no reputation.

## For maintainers

- `scripts/checksums.sh <file>...` writes `SHA256SUMS.txt` next to the files (all files must be in one directory).
- `scripts/verify.sh <release-dir>` checks a staged release against its `SHA256SUMS.txt`.
- `RELEASE.md` has the step-by-step release checklist.

Release assets live on GitHub Releases, not in git; the binary archives are ignored by `.gitignore`. Only `SHA256SUMS.txt` files are committed.

Naming convention inside `releases/vX.Y.Z/`:

```
PhoneDockAgent-macOS-vX.Y.Z.zip
PhoneDockAgent-Windows-vX.Y.Z.zip
SHA256SUMS.txt
```

## License

To be defined. There is no `LICENSE` file yet, so no license is granted and all rights are reserved.
