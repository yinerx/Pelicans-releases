## [⬇️ Download Pelicans 0.9.5](https://github.com/yinerx/Pelicans-releases/releases/download/v0.9.5/Pelicans.zip)

For macOS 27 or later. This build is ad-hoc signed, not notarized by Apple.
The first time you open it, right-click **Pelicans.app** and choose **Open**.

### What's new

- Open hidden icons without Screen Recording
- Hide swallowed icons without waiting for a menu bar scan
- Keep the panel responsive while Core Audio is slow
- Use less CPU while dragging an icon to the pelican
- Rebuild the panel faster with many hidden apps that aren't running
- Keep dragging an icon when it comes back near where it started
- Stop watching menu bar reordering when Accessibility is turned off
- Order the menu bar window by where icons are now
- Never hide a known app again when the list of seen apps is full
- Hide new apps even when their icon check runs late
- Load cached menu bar glyphs without delaying launch
- Release late answers to timed-out hiding requests more reliably
- Open update downloads only from GitHub
- Check for updates once at a time
- Keep Pelicans responsive while uninstalling
- Follow the dragged icon with the pelican's head more smoothly
- Stop redrawing a restored icon once it has landed
- Use less CPU while Notification Center is open from the clock
- Keep a hidden icon drawn while its menu stays open
- Explain why icons of scripts and command-line tools can disappear
- Split the swallow animation curves into phases
- Move the belly drag's drop zones into tested code
- Split the menu bar window's drawing into smaller views
- Format four lines for swift-format
- Break the Runner typealias after the equals sign for swift-format

### Install

1. Unzip **Pelicans.zip**. Right-click **Pelicans.app** and choose **Open** (a double-click is blocked the first time, because the app is ad-hoc signed). It moves itself to **Applications**.
2. Grant **Accessibility** when asked. Allow it again after an update: each ad-hoc build is a new app to macOS.

Updating? Open the new version the same way: it replaces the old one in Applications.

<details>
<summary>Verify the download</summary>

SHA-256 of Pelicans.zip: `1e24eb057467c05d28f8ef45e5572be955042c7b7769138ec097e9f1d11847dd`

Built by GitHub Actions from this release's commit.

`latest.json` is what the app reads to check for updates. `version.json` is the same version, kept alongside it. `Pelicans-dSYM.zip` holds the symbols for crash reports. You don't need any of them to install.
</details>

<!-- versionCode: 40 -->
