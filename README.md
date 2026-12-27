# Klickr for macOS

This tap installs the universal Mac app on Apple Silicon and Intel Macs running macOS 13 or later. [Klickr](https://github.com/SanjeevAryanUni/klickr) plays mechanical keyboard sounds locally as you type.

## Install

```bash
brew tap SanjeevAryanUni/klickr
brew install --cask SanjeevAryanUni/klickr/klickr
```

Review the [release notes and signing status](https://github.com/SanjeevAryanUni/klickr/releases/latest) before opening the app. If macOS cannot verify the publisher, stop and check the download.

Open Klickr and click **Test** in the menu bar to preview a sound. For typing in other apps, enable **Klickr** in **System Settings → Privacy & Security → Input Monitoring**. Choose **Refresh** in Klickr or quit and reopen it. You may need to renew access after an upgrade.

Press **⌘ Shift M** to mute before entering sensitive text. Some password fields do not activate macOS Secure Input.

## Upgrade or uninstall

```bash
brew update
brew upgrade --cask SanjeevAryanUni/klickr/klickr
```

To remove the app, quit Klickr and run `brew uninstall --cask SanjeevAryanUni/klickr/klickr`.
