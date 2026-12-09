cask "znote" do
  arch arm: "-arm64"

  version "4.12.0"
  sha256 arm:   "0ac24493d1aa4217c3b6bdaf033106bcd3f7ccfc1b85c3b4ecb7fe1e9b129ee5",
         intel: "268302cb02e230e60b9dbe3e2f0dcc1337b0595c94db1a9b277e75a64bc00277"

  url "https://github.com/alagrede/znote-app/releases/download/v#{version}/znote-#{version}#{arch}.dmg"
  name "Znote"
  desc "Notes-taking app"
  homepage "https://znote.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "znote.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.tony.znote.sfl*",
    "~/Library/Application Support/znote",
    "~/Library/Preferences/com.tony.znote.plist",
    "~/Library/Saved Application State/com.tony.znote.savedState",
  ]
end
