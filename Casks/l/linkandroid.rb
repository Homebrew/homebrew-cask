cask "linkandroid" do
  arch arm: "arm64", intel: "x64"

  version "2.6.0"
  sha256 arm:   "d561e1897e9c61a625ad84d8f2bc2cbc810469af67ae525888f78bd48b66e850",
         intel: "ceb419e8d2b5797a11d3c571f188f5dd4e15ee2bb39bc7c0365555a469ea78e6"

  url "https://github.com/modstart-lib/linkandroid/releases/download/v#{version}/LinkAndroid-#{version}-mac-#{arch}.dmg"
  name "LinkAndroid"
  desc "Open source android assistant"
  homepage "https://linkandroid.com/"

  depends_on macos: :ventura

  app "LinkAndroid.app"

  uninstall quit: "LinkAndroid"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/linkandroid.sfl*",
    "~/Library/Application Support/linkandroid",
    "~/Library/Preferences/LinkAndroid.plist",
    "~/Library/Saved Application State/LinkAndroid.savedState",
  ]
end
