cask "solidtime" do
  arch arm: "arm64", intel: "x64"

  version "0.4.0"
  sha256 arm:   "48366af6c984bea8efc0a639d6b4f353700dd6f17e8d3b9c9b560f4394c55410",
         intel: "b4f57ce17900a8f612437b3ea2be27e03b14b80f07695ec998b16bce335fc0d4"

  url "https://github.com/solidtime-io/solidtime-desktop/releases/download/v#{version}/solidtime-#{arch}.dmg"
  name "solidtime"
  desc "Open-source time tracker"
  homepage "https://www.solidtime.io/"

  auto_updates true
  depends_on macos: :monterey

  app "solidtime.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.solidtime.desktop.sfl*",
    "~/Library/Application Support/solidtime",
    "~/Library/Caches/io.solidtime.desktop",
    "~/Library/Caches/io.solidtime.desktop.ShipIt",
    "~/Library/Caches/solidtime-updater",
    "~/Library/HTTPStorages/io.solidtime.desktop",
    "~/Library/Logs/solidtime",
    "~/Library/Preferences/ByHost/io.solidtime.desktop.ShipIt.*.plist",
    "~/Library/Preferences/io.solidtime.desktop.plist",
    "~/Library/Saved Application State/io.solidtime.desktop.savedState",
  ]
end
