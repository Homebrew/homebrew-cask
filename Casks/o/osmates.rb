cask "osmates" do
  version "0.5.0"
  sha256 "1d40f0d3976156b75827a9ed00cb7b24f448d3edffeef0e450600138a53a1459"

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
        "~/Library/Caches/com.osmates.OSMates*",
        "~/Library/Caches/OSMates",
        "~/Library/HTTPStorages/com.osmates.OSMates*",
        "~/Library/Preferences/com.osmates.OSMates*.plist",
        "~/Library/Saved Application State/com.osmates.OSMates*.savedState",
      ]
end
