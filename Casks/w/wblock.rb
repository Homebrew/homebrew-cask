cask "wblock" do
  version "4.0.1"
  sha256 "6fb14d6b6c631f0977a34828e7c76840dd1e54054461516e005415430621ced4"

  url "https://github.com/0xCUB3/wBlock/releases/download/#{version}/wBlock-#{version}.dmg"
  name "wBlock"
  desc "Ad blocker for Safari"
  homepage "https://skula.me/project/wblock/"

  depends_on macos: :monterey

  app "wBlock.app"

  uninstall launchctl: "skula.wBlock.FilterUpdateAgent",
            quit:      "skula.wBlock"

  zap launchctl: "skula.wBlock.FilterUpdateAgent",
      trash:     [
        "~/Library/Application Scripts/DNP7DGUB7B.group.skula.wBlock",
        "~/Library/Application Scripts/skula.wBlock*",
        "~/Library/Application Support/wBlock",
        "~/Library/Caches/skula.wBlock",
        "~/Library/Containers/skula.wBlock*",
        "~/Library/Group Containers/DNP7DGUB7B.group.skula.wBlock",
        "~/Library/Preferences/skula.wBlock.plist",
        "~/Library/Saved Application State/skula.wBlock.savedState",
      ]
end
