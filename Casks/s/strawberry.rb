cask "strawberry" do
  arch arm: "arm64", intel: "x64"

  version "1.1.4"
  sha256 arm:   "b40731762ad612a184d0f0a17cce3e801cb5931ecded66edfdc9c61c0029736c",
         intel: "819968b92f5200386850ec3c08c60da05f75aade918589d38bcab788dec4c735"

  url "https://strawberrybucket.com/strawberry-#{version}-#{arch}.dmg"
  name "Strawberry"
  desc "AI-powered web browser"
  homepage "https://strawberrybrowser.com/"

  livecheck do
    url "https://strawberrybucket.com/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Strawberry.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.mirror-browser.sfl*",
    "~/Library/Application Support/strawberry",
    "~/Library/Preferences/com.mirror-browser.plist",
  ]
end
