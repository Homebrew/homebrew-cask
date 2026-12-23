cask "hark" do
  version "0.1.29"
  sha256 "07137abb4ecee5501cbab74fc50576c4a7900deec104703c3813b99ba541fa8c"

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
