cask "znote" do
  arch arm: "-arm64"

  version "4.13.0"
  sha256 arm:   "a92542924575966150218a74b87cebd86087e03f5e2f56fa3ec08742ff5c0fa4",
         intel: "c2d4f656b8326e1e53b2951fe052f2a5b4f722576b14a291ef7ab1d191dddd58"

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
