cask "phoenix-code" do
  arch arm: "aarch64", intel: "x64"

  version "5.5.14"
  sha256 arm:   "ebe2d9c62addbf0f69c727daebac4fbe03ec8c80e09b9b1ff369626728d91ac6",
         intel: "953db739e52a325d9a3ca773a428a7c74fc9799752bdb7b49399de6bde43df49"

  url "https://github.com/phcode-dev/phoenix-desktop/releases/download/prod-app-v#{version}/Phoenix.Code_#{version}_#{arch}.dmg"
  name "Phoenix Code"
  desc "Code editor"
  homepage "https://phcode.io/"

  livecheck do
    url "https://updates.phcode.io/tauri/update-latest-stable-prod.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on :macos

  app "Phoenix Code.app"

  zap trash: [
        "~/Library/Application Support/io.phcode",
        "~/Library/Caches/io.phcode",
        "~/Library/HTTPStorages/io.phcode.binarycookies",
        "~/Library/Saved Application State/io.phcode.savedState",
        "~/Library/WebKit/io.phcode",
      ],
      rmdir: "~/Documents/Phoenix Code"
end
