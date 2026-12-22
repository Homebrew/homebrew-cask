cask "work-louder-input" do
  arch arm: "-arm64"

  version "1.2.1"
  sha256 arm:   "69a642eb080b453e543e9ee5b8a1e1cbac36912245ad779aa67a2218d69d777a",
         intel: "4b9d296c37ddab8e25a282976ea7d348d85f8547c36eafa9194ea471ef5a28b0"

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
