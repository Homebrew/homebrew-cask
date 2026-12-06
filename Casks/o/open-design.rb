cask "open-design" do
  arch arm: "arm64", intel: "x64"

  version "0.27.3"
  sha256 arm:   "a34cb5b90a07b6aa531489783a4a69911f20b0e25762ebee06e0c91cb1c942b5",
         intel: "c6fe9db8e86a45985c9333ba9d39b5b07d0f9c7945ce7d3ba90939101d2c7cff"

  url "https://github.com/nexu-io/open-design/releases/download/open-design-v#{version}/open-design-#{version}-mac-#{arch}.dmg"
  name "Open Design"
  desc "Local-first, agent-native design tool"
  homepage "https://open-design.ai/"

  livecheck do
    url :url
    regex(/open-design[._-]v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on macos: :monterey

  app "Open Design.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.open-design.desktop.sfl*",
    "~/Library/Application Support/Open Design",
    "~/Library/Preferences/io.open-design.desktop.plist",
  ]
end
