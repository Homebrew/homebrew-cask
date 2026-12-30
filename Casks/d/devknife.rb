cask "devknife" do
  version "1.21.0"
  sha256 "bd7a3b7b6bd973d9629c5fd685c33962845c6fe995b02c090b1ae7728b639037"

  url "https://files.solotuna.com/devknife/DevKnife-#{version}.dmg"
  name "DevKnife"
  desc "Collection of handy developer tools"
  homepage "https://devknife.app/"

  livecheck do
    url "https://files.solotuna.com/devknife/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "DevKnife.app"

  uninstall quit: "com.solotuna.devknife"

  zap trash: [
    "~/Library/Application Support/com.solotuna.devknife",
    "~/Library/Application Support/DevKnife",
    "~/Library/Preferences/com.solotuna.devknife.plist",
  ]
end
