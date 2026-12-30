cask "localsr" do
  version "0.8.3-beta"
  sha256 "13084f6d4d6a77bc553925337b4f4f1fbf15b245203958e2b93e87a67303c0ee"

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
