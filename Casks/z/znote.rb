cask "znote" do
  arch arm: "-arm64"

  version "4.16.0"
  sha256 arm:   "f46e1bc420bfe5bab63eaf42b88045547a09418d8b5a6ccbc54edfa839099707",
         intel: "f1e39e2eee0ad8076e54df03ad64ffd858d76f5522843ab7b142660b6009f04e"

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
