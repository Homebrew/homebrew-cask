cask "osmates" do
  version "0.3.0"
  sha256 "449211592445c68f3996ce098645f60fb83cb0a014555ac7e3359c02586713c8"

  url "https://github.com/osmates/osmates/releases/download/v#{version}-beta.1/OSMates-#{version}.dmg"
  name "OSMates"
  desc "Linux, Windows and macOS virtual machines that AI agents can drive"
  homepage "https://osmates.com/"

  livecheck do
    url "https://downloads.osmates.com/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "OSMates.app"
  binary "#{appdir}/OSMates.app/Contents/Helpers/osmates"

  zap launchctl: [
        "com.osmates.OSMates.Daemon",
        "com.osmates.OSMates.Login",
        "com.osmates.OSMates.Remote",
      ],
      trash:     [
        "~/Library/Caches/com.osmates.OSMates*",
        "~/Library/Caches/OSMates",
        "~/Library/HTTPStorages/com.osmates.OSMates*",
        "~/Library/Preferences/com.osmates.OSMates*.plist",
        "~/Library/Saved Application State/com.osmates.OSMates*.savedState",
      ]
end
