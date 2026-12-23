cask "editroom" do
  version "1.5.1"
  sha256 "b07d5df68e7e65153f7157fbad48cfb01243302b41ddae7e48c21281137f7916"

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
