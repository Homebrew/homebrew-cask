cask "editroom" do
  version "1.3.12"
  sha256 "cdbd9ee22f625d9cdbab116ac9490bffe8d5b74dbf9edba7b8ad23538f8fd559"

  url "https://github.com/robbietilton/Editroom/releases/download/v#{version}/Editroom.dmg"
  name "Editroom"
  desc "Video editor"
  homepage "https://robbietilton.com/editroom"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Editroom.app"

  uninstall quit: "com.wonderassembly.Editroom"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.wonderassembly.editroom.sfl*",
    "~/Library/Application Support/CutAndPlay",
    "~/Library/Application Support/Editroom",
    "~/Library/Caches/com.wonderassembly.Editroom",
    "~/Library/HTTPStorages/com.wonderassembly.Editroom",
    "~/Library/Preferences/com.wonderassembly.CutAndPlay.plist",
    "~/Library/Preferences/com.wonderassembly.Editroom.plist",
    "~/Library/Saved Application State/com.wonderassembly.Editroom.savedState",
  ]
end
