cask "autoclip" do
  version "1.8.5"
  sha256 "5ea1c66d66e7e9e2449336bd167011504173eb73a0ecb3301db0ec2761eaf63f"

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
