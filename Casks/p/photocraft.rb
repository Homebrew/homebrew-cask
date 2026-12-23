cask "photocraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.24.6"
  sha256 arm:          "27374a348493300059273cac4b8f62ddc2d732b946b90bec42820eb6f80f2117",
         intel:        "27374a348493300059273cac4b8f62ddc2d732b946b90bec42820eb6f80f2117",
         arm64_linux:  "8a06033d0af3b3415565b05b4faa531b386301dc3454eb9b68e73825f921f840",
         x86_64_linux: "997155e6c0eeec84b90011f5d2e409414d730b9e62dc17b203ffb18edcb899fa"

  on_macos do
    app "PhotoCraft.app"

    zap trash: [
      "~/Library/Application Support/Photocraft",
      "~/Library/Preferences/ai.storyteller.photocraft.plist",
    ]
  end
  on_linux do
    app_image "photocraft-#{version}-linux-#{arch}.AppImage", target: "PhotoCraft.AppImage"

    zap trash: [
      "~/.config/photocraft",
      "~/.local/share/icons/hicolor/*/apps/ai.storyteller.photocraft.*",
    ]
  end

  url "https://github.com/storytold/photocraft/releases/download/v#{version}/photocraft-#{version}-#{url_end}"
  name "PhotoCraft"
  desc "Image editor"
  homepage "https://getartcraft.com/apps/photocraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
