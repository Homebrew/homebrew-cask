cask "colamd" do
  arch arm: "arm64", intel: "x64"

  version "2.8.5"
  sha256 arm:   "f72c07a6aacdad09ff9b6237f39ad21abbee3e0a8eeff765880f86f5150f66a9",
         intel: "d16000aaf8a528ee540a0ce1dbd805c562b5ff486fbe6782d7c88048bb0d634f"

  url "https://github.com/marswaveai/ColaMD/releases/download/v#{version}/ColaMD-#{version}-#{arch}.dmg"
  name "ColaMD"
  desc "Markdown editor"
  homepage "https://colamd.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "ColaMD.app"

  zap trash: [
    "~/.colamd",
    "~/Library/Application Support/colamd",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/ai.marswave.colamd.sfl*",
    "~/Library/Preferences/ai.marswave.colamd.plist",
  ]
end
