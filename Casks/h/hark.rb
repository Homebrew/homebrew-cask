cask "hark" do
  version "0.1.31"
  sha256 "d1420429d9ab01e81ab7c4632991e9d8bb1386e915bb583797138f84e400a380"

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
