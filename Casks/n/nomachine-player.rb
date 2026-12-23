cask "nomachine-player" do
  version "10.3.10_1"
  sha256 "1b324817922c5de5aa2ebc4b9e81814c2e1a409326a356910a76a12304afe288"

  url "https://download.nomachine.com/download/#{version.major_minor}/MacOSX/nomachine-player_#{version}.dmg"
  name "NoMachine Player"
  desc "Remote desktop software"
  homepage "https://www.nomachine.com/"

  livecheck do
    url "https://download.nomachine.com/download/?id=7&platform=mac"
    regex(/nomachine[._-]player[._-]v?(\d+(?:[._]\d+)+)\.dmg/i)
  end

  depends_on :macos

  pkg "NoMachine.pkg"

  # A launchctl job ordinarily manages uninstall once the app bundle is removed
  # To ensure it ran, verify if /Library/Application Support/NoMachine/nxuninstall.sh no longer exists
  uninstall launchctl: [
              "com.nomachine.launchconf",
              "com.nomachine.uninstall",
              "com.nomachine.uninstallAgent",
            ],
            pkgutil:   [
              "com.nomachine.*",
              "com.nomachine.nomachine.NoMachine*.pkg",
            ],
            delete:    "/Applications/NoMachine.app"

  zap trash: [
        "/Library/Application Support/NoMachine",
        "~/.nx",
        "~/Library/Preferences/com.nomachine.nxdock.plist",
      ],
      rmdir: "~/Documents/NoMachine"
end
