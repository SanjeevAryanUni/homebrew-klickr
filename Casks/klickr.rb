cask "klickr" do
  version "2.3.0"
  sha256 "5a0442714302ab5a703844c2975d40eaaabc29007dd5a5d8ad1bcbabe4a2b2c1"

  url "https://github.com/SanjeevAryanUni/klickr/releases/download/v#{version}/Klickr-macOS-universal.zip"
  name "Klickr"
  desc "Velocity-sensitive mechanical keyboard acoustics"
  homepage "https://github.com/SanjeevAryanUni/klickr"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Klickr.app"

  caveats <<~EOS
    Klickr needs Accessibility and Input Monitoring permission:
      System Settings -> Privacy & Security -> Accessibility -> enable Klickr
      System Settings -> Privacy & Security -> Input Monitoring -> enable Klickr
    Current GitHub Release builds are ad-hoc signed (not notarized), so on
    first launch macOS may block Klickr: right-click Klickr.app -> Open, or
    run: xattr -dr com.apple.quarantine /Applications/Klickr.app
    You may also need to re-enable the permissions above after an upgrade.
  EOS

  zap trash: [
    "~/Library/Application Support/Klickr",
    "~/Library/Preferences/com.klickr.app.plist",
  ]
end
