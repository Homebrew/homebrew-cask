cask "znote" do
  arch arm: "-arm64"

  version "4.17.0"
  sha256 arm:   "2a37e65966cfb6ae77888354e773152149972bf2028adea34f7805575cfb420e",
         intel: "9ea9d77d236681873696105e236781123805e0b2d263b75c68376dec4da9c33c"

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
