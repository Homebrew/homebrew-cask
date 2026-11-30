cask "sizzy" do
  arch arm: "arm64", intel: "x64"

  version "77.1.13"
  sha256 :no_check

  url "https://proxy.sizzy.co/updates/download/mac?arch=#{arch}"
  name "Sizzy"
  desc "Tool to simulate responsive designs on multiple devices"
  homepage "https://sizzy.co/"

  livecheck do
    url :url
    regex(/Sizzy[._-]v?(\d+(?:\.\d+)+)(?:[._-]#{arch})?\.dmg/i)
    strategy :header_match
  end

  auto_updates true
  depends_on macos: :ventura

  app "Sizzy.app"

  uninstall quit: "com.kitze.sizzy"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.kitze.sizzy.sfl*",
    "~/Library/Application Support/Sizzy",
    "~/Library/Logs/Sizzy",
    "~/Library/Preferences/com.kitze.sizzy.plist",
    "~/Library/Saved Application State/com.kitze.sizzy.savedState",
  ]
end
