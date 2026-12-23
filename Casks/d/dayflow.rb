cask "dayflow" do
  version "2.9.11"
  sha256 "71200191594c6b22652a38d59d27ef11a32b52e9df4e7c957e181035c05fd6be"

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
