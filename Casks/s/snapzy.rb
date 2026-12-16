cask "snapzy" do
  version "2.3.4"
  sha256 "29ac0a951de81e1e29d142b26aeccbe2ef58f478bdb6c049b2f98491b914fbb0"

  url "https://github.com/duongductrong/Snapzy/releases/download/v#{version}/Snapzy-v#{version}.dmg"
  name "Snapzy"
  desc "Native screenshots, recording, annotation, and editing from the menu bar"
  homepage "https://snapzy.app/"

  auto_updates true
  depends_on macos: :ventura

  app "Snapzy.app"
  binary "#{appdir}/Snapzy.app/Contents/Helpers/snapzy"
  generate_completions_from_executable "#{appdir}/Snapzy.app/Contents/Helpers/snapzy", "--generate-completion-script"

  zap trash: [
    "~/.config/snapzy",
    "~/Library/Application Support/Snapzy",
    "~/Library/Caches/com.trongduong.snapzy",
    "~/Library/HTTPStorages/com.trongduong.snapzy",
    "~/Library/Logs/Snapzy",
    "~/Library/Preferences/com.trongduong.snapzy.plist",
  ]
end
