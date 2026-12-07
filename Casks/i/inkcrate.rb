cask "inkcrate" do
  version "1.0.0"
  sha256 "04e32e13d9095fd54203ae10090647233076fcde6e0e3510233c6e8f662c28ee"

  url "https://github.com/kwinkich/inkcrate/releases/download/v#{version}/Inkcrate-#{version}-universal.dmg"
  name "Inkcrate"
  desc "Local-first music player with no account, cloud, or telemetry"
  homepage "https://github.com/kwinkich/inkcrate"

  depends_on macos: :sonoma

  app "Inkcrate.app"

  zap trash: [
    "~/Library/Application Support/Inkcrate",
    "~/Library/Preferences/local.inkcrate.player.plist",
  ]

  caveats <<~EOS
    Inkcrate is ad-hoc signed and not notarized. If macOS blocks the app:

      xattr -dr com.apple.quarantine /Applications/Inkcrate.app

    Or right-click the app and choose Open.
  EOS
end
