cask "hark" do
  version "0.1.32"
  sha256 "d5da07f4ff6d8513039f9f20da0faa2e0b4d0ee5efd3437921b5cce6db4e3c8d"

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
