cask "shiyin" do
  version "6.5.0"
  sha256 "c386351aa140fdd7a82efdfa2f77e9c8fd0a8679e78819c286e7795ee7691349"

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
