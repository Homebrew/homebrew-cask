cask "open-design" do
  arch arm: "arm64", intel: "x64"

  version "0.27.4"
  sha256 arm:   "72702d837c50fdcbaed4def4767b5497806e0f5236c7d2b4aa6f86c21ca4f4d8",
         intel: "4c30cba0f61d1d4f9f3d8c440bfe97a85640ac416f541d9b543e7f056595f01d"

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
