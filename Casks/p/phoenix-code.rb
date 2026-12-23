cask "phoenix-code" do
  arch arm: "aarch64", intel: "x64"

  version "5.5.13"
  sha256 arm:   "7419ea32a4b1fbc92ad46407ce3dea6ac93655206a36e3a7c4a134b129434acf",
         intel: "ad205024ef79d43566310a0213509295a6ade4e48d85cc938c50b6f9e057294d"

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
