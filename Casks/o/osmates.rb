cask "osmates" do
  version "0.4.0"
  sha256 "784b9557459794905c262ffae1752b17f6351178a0835d8e57949f3e7fa706c0"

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
