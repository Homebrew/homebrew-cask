cask "010-editor" do
  arch arm: "ARM64", intel: "64"

  version "17.0.3"
  sha256 arm:   "2e245da9818d523b74055cf954cbd291e7c54fcd3a504d476f85cbf80f163a7a",
         intel: "844a7b5f6b3a6938857cd5dc7b4c6bffb220b1a95cb467a3d9b85be8e74ff4a9"

  url "https://download.sweetscape.com/010EditorMac#{arch}Installer#{version}.dmg"
  name "010 Editor"
  desc "Text editor"
  homepage "https://www.sweetscape.com/"

  livecheck do
    url "https://www.sweetscape.com/download/010editor/"
    regex(/Version:?\s*(\d+(?:\.\d+)+),\s*macOS/i)
  end

  depends_on :macos

  app "010 Editor.app"

  uninstall quit: "com.SweetScape.010Editor"

  zap trash: [
        "~/.config/SweetScape",
        "~/Library/Application Support/SweetScape",
        "~/Library/Saved Application State/com.SweetScape.010Editor.savedState",
      ],
      rmdir: "~/Documents/SweetScape"
end
