cask "snapzy" do
  version "2.3.3"
  sha256 "308b17e8a9de6188078a7d68a910950f4b62dfc1937f1f2ec45a896ec44581ea"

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
