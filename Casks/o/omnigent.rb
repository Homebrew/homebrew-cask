cask "omnigent" do
  arch arm: "mac", intel: "mac-x64"

  version "0.26.0"
  sha256 arm:   "0bb78e8e27061843432b0932e016f8cb76338e9cee7533b0fa1ee923473d34fc",
         intel: "ccb68d44200d7ac11fbb82fea255bf147cbfa9bc95f1ce486a291d128fc899d4"

  url "https://omnigent.ai/download/#{arch}/v#{version}"
  name "Omnigent"
  desc "Run and orchestrate AI coding agents"
  homepage "https://omnigent.ai/"

  livecheck do
    url "https://omnigent.ai/_desktop/updates/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "Omnigent.app"

  zap trash: [
        "~/Library/Application Support/Omnigent",
        "~/Library/Caches/ai.omnigent.desktop",
        "~/Library/Caches/ai.omnigent.desktop.ShipIt",
        "~/Library/Caches/omnigent-desktop-electron-updater",
        "~/Library/HTTPStorages/ai.omnigent.desktop",
        "~/Library/Logs/Omnigent",
        "~/Library/Preferences/ai.omnigent.desktop.plist",
        "~/Library/Saved Application State/ai.omnigent.desktop.savedState",
      ],
      rmdir: "~/.omnigent"
end
