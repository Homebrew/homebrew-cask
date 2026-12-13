cask "snapzy" do
  version "2.3.0"
  sha256 "b6272767c972ab61bc067b7fa8d0f9c4cd7c8491bb33c6559dc21c3d86c2f44b"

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
