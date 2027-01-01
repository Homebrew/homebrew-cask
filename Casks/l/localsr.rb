cask "localsr" do
  version "0.8.4-beta"
  sha256 "9e0ae40cecc1ec4dd60a9e3f2b9f0963ad600d765b5914d7ece993ee36eeee3c"

  url "https://github.com/HerRei/local-upscale/releases/download/v#{version}/LocalSR-v#{version}-macOS-arm64.dmg"
  name "LocalSR"
  desc "Offline image and video upscaler"
  homepage "https://localsr.com/"

  livecheck do
    url "https://localsr.com/updates/beta.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "LocalSR.app"

  zap trash: [
    "~/Library/Application Support/LocalSR",
    "~/Library/Caches/com.localsr.desktop.next",
    "~/Library/Caches/LocalSR",
    "~/Library/Caches/localsr-next",
    "~/Library/Caches/localsr-worker",
    "~/Library/HTTPStorages/localsr-worker",
    "~/Library/Preferences/com.localsr.desktop.next.plist",
    "~/Library/Preferences/com.localsr.desktop.plist",
    "~/Library/Preferences/com.localsr.LocalSR.plist",
    "~/Library/Saved Application State/com.localsr.desktop.next.savedState",
    "~/Library/Services/Enhance with LocalSR Next Preview.workflow",
    "~/Library/Services/Enhance with LocalSR.workflow",
    "~/Library/WebKit/com.localsr.desktop.next",
    "~/Library/WebKit/localsr-next",
  ]
end
