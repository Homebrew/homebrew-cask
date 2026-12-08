cask "work-louder-input" do
  arch arm: "-arm64"

  version "1.2.0"
  sha256 arm:   "983b9fed2f727074c09bc93a8251f3117349812e13b4608b7e4e330e22e771f7",
         intel: "620a569b922eda1e641d8bf1c9c9631d9f59c7a36fa5eb15a30b3f2b050e00db"

  url "https://github.com/worklouder/input-releases/releases/download/v#{version}/input-#{version}#{arch}.dmg"
  name "Input"
  desc "Keyboard configurator for Work Louder devices"
  homepage "https://worklouder.cc/input"

  auto_updates true
  depends_on macos: :monterey

  app "input.app"

  uninstall quit: "it.focusense.input-app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/it.focusense.input-app.sfl*",
    "~/Library/Application Support/input",
    "~/Library/Caches/input-updater",
    "~/Library/Caches/it.focusense.input-app",
    "~/Library/Logs/input",
    "~/Library/Preferences/it.focusense.input-app.plist",
  ]
end
