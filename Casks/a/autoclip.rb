cask "autoclip" do
  version "1.7.6"
  sha256 "9e8342386762132e06e792bc6b243fbd525cd99d72510af4818b5d50d469a18f"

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
