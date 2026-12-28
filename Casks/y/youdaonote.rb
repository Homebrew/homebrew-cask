cask "youdaonote" do
  arch arm: "-arm64"

  version "8.3.2"
  sha256 arm:   "685a276801069367e2ae49a33ae14279eafc67625e8914b04e82dfc6fa340ca3",
         intel: "f63686f0ca3cfa60afeb4e3d233eb40df8ae63766fe1c5ab23857f9b2cbbf560"

  url "https://artifact.lx.netease.com/download/ynote-electron/%E6%9C%89%E9%81%93%E4%BA%91%E7%AC%94%E8%AE%B0-#{version}#{arch}.dmg",
      user_agent: :fake
  name "youdaonote"
  name "有道云笔记"
  desc "Multi-platform note application"
  homepage "https://note.youdao.com/"

  livecheck do
    url "https://artifact.lx.netease.com/download/ynote-electron/latest-mac.yml"
    strategy :electron_builder
  end

  depends_on :macos

  app "有道云笔记.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ynote-desktop.sfl*",
    "~/Library/Application Support/ynote-desktop",
    "~/Library/Containers/com.youdao.note.YoudaoNoteMac",
    "~/Library/Logs/ynote-desktop",
    "~/Library/Preferences/ynote-desktop.plist",
    "~/Library/Saved Application State/com.youdao.YoudaoDict.savedState",
  ]
end
