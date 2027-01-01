cask "osmates" do
  version "0.11.0"
  sha256 "d151b2677822d2efc671ebfb02538bf7c639c245f573f54cdac100c54e6ac8f3"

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
