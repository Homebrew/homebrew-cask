cask "sleek-app" do
  arch arm: "arm64", intel: "x64"

  version "2.3.0"
  sha256 arm:   "78d54cf1692336f160d7c14d625931e836e0a2e69f2fea2a6f0ca30771b4b88c",
         intel: "73f8e7304d5b76384fccc24c76deab5ba972fbfdca934a968429b3d7ea7b123f"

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
