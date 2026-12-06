cask "znote" do
  arch arm: "-arm64"

  version "4.11.1"
  sha256 arm:   "21108c83eff28cf3e99125ba565b4385f2b1a6d31709fdf4126766cb3b4330ee",
         intel: "a24f7305b02298f1a37915967615e5ba5f86c97169219e3451da871d3d750ca9"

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
