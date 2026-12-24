cask "siyuan" do
  arch arm: "-arm64"

  version "3.9.1"
  sha256 arm:   "6945c3aa89147ba2cc01785dede496058b1e134617bfd2d849e6dadd9be154f1",
         intel: "4759a984cf135e88fb95c9e25397cfee1c567615b4d773dac9049d1bd6a9f647"

  url "https://github.com/siyuan-note/siyuan/releases/download/v#{version}/siyuan-#{version}-mac#{arch}.dmg"
  name "SiYuan"
  desc "Local-first personal knowledge management system"
  homepage "https://github.com/siyuan-note/siyuan"

  auto_updates true
  depends_on macos: :monterey

  app "SiYuan.app"
  binary "#{appdir}/SiYuan.app/Contents/Resources/kernel/SiYuan-Kernel", target: "siyuan"

  zap trash: [
    "~/.siyuan",
    "~/Library/Application Scripts/FJT3K7XAD8.org.b3log.siyuan.quicklook",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.b3log.siyuan.sfl*",
    "~/Library/Application Support/SiYuan",
    "~/Library/Application Support/SiYuan-Electron",
    "~/Library/Group Containers/FJT3K7XAD8.org.b3log.siyuan.quicklook",
    "~/Library/Preferences/org.b3log.siyuan.plist",
    "~/Library/Saved Application State/org.b3log.siyuan.savedState",
  ]
end
