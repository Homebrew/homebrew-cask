cask "znote" do
  arch arm: "-arm64"

  version "4.15.0"
  sha256 arm:   "7227c229827bf49c5f6e6c6269ef97ba3c3bffb4348aea953897a18e3d8d1d04",
         intel: "8b65ef68cb49cb6dc4ef89d2b6bbd033e8c911443ca72fa115d3d9f0bf8c249c"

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
