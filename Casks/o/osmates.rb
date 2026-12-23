cask "osmates" do
  version "0.8.0"
  sha256 "716645198e32259a216bbe0cf2496e80b4b8b6c8800d63e1c47f4d5afcae4476"

  url "https://github.com/osmates/osmates/releases/download/v#{version}-beta.1/OSMates-#{version}.dmg"
  name "OSMates"
  desc "Virtual machine manager that AI agents can control"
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
        "~/Library/Application Support/OSMates",
        "~/Library/Caches/com.osmates.OSMates*",
        "~/Library/Caches/OSMates",
        "~/Library/HTTPStorages/com.osmates.OSMates",
        "~/Library/Preferences/com.osmates.OSMates.Daemon.plist",
        "~/Library/Preferences/com.osmates.OSMates.plist",
        "~/Library/Preferences/com.osmates.OSMates.Worker.plist",
      ]
end
