cask "yogurt" do
  version "0.3.128"
  sha256 "cdfe8bb5fc142b6ac7c06a3be69ea945aa99f4e1bbb59164d2f9376432c5a41f"

  url "https://github.com/FrigadeHQ/yogurt/releases/download/v#{version}/Yogurt-mac-arm64.dmg"
  name "Yogurt"
  desc "Meeting recorder, transcriber and note taker"
  homepage "https://yogurt.so/"

  # Releases are only published once every platform's build succeeds, so some
  # tags never receive a release.
  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Yogurt.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/so.yogurt.app.sfl*",
    "~/Library/Application Support/Yogurt",
    "~/Library/Caches/so.yogurt.app",
    "~/Library/Caches/so.yogurt.app.ShipIt",
    "~/Library/Caches/yogurt-updater",
    "~/Library/Preferences/so.yogurt.app.plist",
    "~/Library/Saved Application State/so.yogurt.app.savedState",
  ]
end
