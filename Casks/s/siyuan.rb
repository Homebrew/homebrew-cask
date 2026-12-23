cask "siyuan" do
  arch arm: "-arm64"

  version "3.9.0"
  sha256 arm:   "a3cb855432725b1cbec8a7fe74bb9c61b11fcffc62933f7f59a03154cea62817",
         intel: "86170dfa4d8b7f6d211613a3a2995383d9eb02cdd63fd6fa0e83fffd5303a918"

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
