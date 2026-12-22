cask "znote" do
  arch arm: "-arm64"

  version "4.18.0"
  sha256 arm:   "af511f5652459474dff8d360bdc23c8ef89c60dd3d633b2352c5e6e8785b1f91",
         intel: "14b73d90ceb7a91685afd0aa879bf7a10110d643905f2f0013a451112677545a"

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
