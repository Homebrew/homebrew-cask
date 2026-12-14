cask "znote" do
  arch arm: "-arm64"

  version "4.14.0"
  sha256 arm:   "414486b36ff594be24b56666c34b105bb359b63a1b850b8f35167ebc76cba24c",
         intel: "82ea0e9d791aea6595fadb24b953440cf443edcd60900c33bbe499d48577c151"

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
