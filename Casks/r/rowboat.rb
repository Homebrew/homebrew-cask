cask "rowboat" do
  arch arm: "arm64", intel: "x64"

  version "1.1.4"
  sha256 arm:   "cbc9350a51aa90698258a6288c4f3f011fb6d4ad86f2f885a62ad1e6e6316ba6",
         intel: "f8acd2822d315bd627afbf43124aa21efd40cb4fc9fdd6e4e71492a33ec3ce0c"

  url "https://github.com/rowboatlabs/rowboat/releases/download/v#{version}/Rowboat-darwin-#{arch}-#{version}.zip"
  name "Rowboat"
  desc "Open-source AI coworker, with memory"
  homepage "https://www.rowboatlabs.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Rowboat.app"

  zap trash: [
    "~/.rowboat",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.rowboat.app.sfl*",
    "~/Library/Application Support/Rowboat",
    "~/Library/Caches/com.rowboat.app*",
    "~/Library/HTTPStorages/com.rowboat.app",
    "~/Library/Preferences/com.rowboat.app.plist",
  ]
end
