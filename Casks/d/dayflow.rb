cask "dayflow" do
  version "2.9.10"
  sha256 "64a4224c186ad301495e4a2b47f0cbd8af5dace6fac73323886325b166fa2a75"

  url "https://github.com/JerryZLiu/Dayflow/releases/download/v#{version}/Dayflow.dmg"
  name "Dayflow"
  desc "Generate a timeline of your day, automatically"
  homepage "https://github.com/JerryZLiu/Dayflow"

  livecheck do
    url "https://jerryzliu.github.io/Dayflow/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Dayflow.app"
  binary "#{appdir}/Dayflow.app/Contents/Helpers/dayflow"

  uninstall quit: "teleportlabs.com.Dayflow"

  zap trash: [
    "~/Library/Application Scripts/teleportlabs.com.Dayflow",
    "~/Library/Application Support/Dayflow",
    "~/Library/Application Support/teleportlabs.com.Dayflow",
    "~/Library/Caches/teleportlabs.com.Dayflow",
    "~/Library/Containers/teleportlabs.com.Dayflow",
    "~/Library/HTTPStorages/teleportlabs.com.Dayflow",
    "~/Library/Preferences/teleportlabs.com.Dayflow.plist",
    "~/Library/WebKit/teleportlabs.com.Dayflow",
  ]
end
