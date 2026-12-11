cask "hark" do
  version "0.1.27"
  sha256 "a0a39d007a4fb6f10e3d5677ea3ca8bbe83addc1390ecf8c5f7ca57c3c5b6b59"

  url "https://assets.hark.com/desktop/stable/#{version}/Hark_#{version}_universal.dmg"
  name "Hark"
  desc "AI assistant"
  homepage "https://hark.com/mac"

  livecheck do
    url "https://assets.hark.com/desktop/stable/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Hark.app"

  zap trash: [
    "~/Library/Application Support/com.harklabs.hark.mac",
    "~/Library/Caches/com.harklabs.hark.mac",
    "~/Library/HTTPStorages/com.harklabs.hark.mac.binarycookies",
    "~/Library/Logs/com.harklabs.hark.mac",
    "~/Library/Preferences/com.harklabs.hark.mac.plist",
    "~/Library/WebKit/com.harklabs.hark.mac",
  ]
end
