cask "autoclip" do
  version "1.8.0"
  sha256 "bca2958e1ec3af4024f36bf639ffb3199c9a9c7068ff94549d9477945faf9f27"

  url "https://github.com/zhouxiaoka/autoclip/releases/download/v#{version}/AutoClip.Desktop_#{version}_aarch64.dmg"
  name "AutoClip Desktop"
  desc "Create video highlights and compilations with AI"
  homepage "https://autoclip.tv/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "AutoClip Desktop.app"

  zap trash: [
    "~/Library/Application Support/AutoClip",
    "~/Library/Application Support/com.autoclip.desktop",
    "~/Library/Caches/com.autoclip.desktop",
    "~/Library/Logs/com.autoclip.desktop",
    "~/Library/Preferences/com.autoclip.desktop.plist",
    "~/Library/WebKit/com.autoclip.desktop",
  ]
end
