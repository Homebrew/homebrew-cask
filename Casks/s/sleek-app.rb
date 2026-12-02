cask "sleek-app" do
  arch arm: "arm64", intel: "x64"

  version "2.2.0"
  sha256 arm:   "b279533d309fb07f5920f22f343e0036ed37bceed0fc8eda436dee01123c459c",
         intel: "2bc3f9d90d5a3fc25d094409b7f5bcfe92ae00612e838d6aedce9a2399f4f2c4"

  url "https://github.com/ransome1/sleek/releases/download/v#{version}/sleek-#{version}-mac-#{arch}.dmg"
  name "sleek"
  desc "Todo manager based on the todo.txt syntax"
  homepage "https://github.com/ransome1/sleek"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "sleek.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.todotxt.sleek.sfl*",
    "~/Library/Application Support/sleek",
    "~/Library/Preferences/com.todotxt.sleek.plist",
    "~/Library/Saved Application State/com.todotxt.sleek.savedState",
  ]
end
