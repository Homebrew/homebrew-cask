cask "editroom" do
  version "1.7"
  sha256 "f0ea53a5bf47172bacf5a369af1eafceedb8e4626f58864829079a484c1d6d1b"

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
