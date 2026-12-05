cask "freedv" do
  version "2.4.1"
  sha256 "e5683d1ac51ca36b9c3458bdfe604bf4b9718e89bdec2d1ccab6035967f2b287"

  url "https://github.com/freedv/freedv-gui/releases/download/v#{version}/FreeDV-#{version}.dmg"
  name "FreeDV"
  desc "Digital voice modem for HF amateur radio"
  homepage "https://freedv.org/"

  depends_on :macos

  app "FreeDV.app"

  zap trash: [
        "~/Library/Preferences/FreeDV Preferences",
        "~/Library/Preferences/FreeDV-State Preferences",
        "~/Library/Preferences/org.freedv.freedv.plist",
      ],
      rmdir: "~/Documents/freedv"
end
