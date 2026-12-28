cask "shiyin" do
  version "6.6.0"
  sha256 "569175b43fb415cf752cb782c090e8f3d2f704e2391885a173b95f6392176a6d"

  url "https://github.com/juinwei7/Shiyin/releases/download/v#{version}/Shiyin-#{version}.dmg"
  name "Shiyin"
  name "拾音"
  desc "Meeting recorder and transcription tool"
  homepage "https://shiyin.weibuilds.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Shiyin.app"

  zap trash: [
    "~/Library/Application Support/Shiyin",
    "~/Library/Caches/com.weiwei.shiyin",
    "~/Library/HTTPStorages/com.weiwei.shiyin",
    "~/Library/HTTPStorages/com.weiwei.shiyin.binarycookies",
    "~/Library/Preferences/com.weiwei.shiyin.plist",
    "~/Library/Saved Application State/com.weiwei.shiyin.savedState",
  ]
end
