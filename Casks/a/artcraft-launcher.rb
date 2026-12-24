cask "artcraft-launcher" do
  arch arm: "aarch64", intel: "x86_64"
  platform_suffix = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.21.2"
  sha256 arm:          "d7d323e681abf55fe8b84ea12ccb4600d870962561bd97a4404ffeb2e7da9f11",
         intel:        "d7d323e681abf55fe8b84ea12ccb4600d870962561bd97a4404ffeb2e7da9f11",
         arm64_linux:  "dd20b66f30c84b23e9664a4cdc370d361b57384358209100feafd0e453918fb9",
         x86_64_linux: "7a3a96f8b9a17823f7de0a1d4e352f5648402c0378ef13d0633b7a5c96b2fc56"

  on_macos do
    app "ArtCraft Launcher.app"

    uninstall quit: "ai.storyteller.artcraft-launcher"

    zap trash: [
      "~/Library/Application Support/ai.storyteller.artcraft-launcher",
      "~/Library/Application Support/ArtCraft Launcher",
      "~/Library/Caches/ArtCraft Launcher",
      "~/Library/Preferences/ai.storyteller.artcraft-launcher.plist",
    ]
  end
  on_linux do
    app_image "artcraft-launcher-#{version}-linux-#{arch}.AppImage", target: "artcraft-launcher.AppImage"

    zap trash: [
          "~/.cache/artcraft-launcher",
          "~/.local/share/artcraft-launcher",
          "~/.local/share/ArtCraft/versions",
        ],
        rmdir: "~/.local/share/ArtCraft"
  end

  url "https://github.com/storytold/craft-launcher/releases/download/v#{version}/artcraft-launcher-#{version}-#{platform_suffix}"
  name "ArtCraft Launcher"
  desc "Installer and updater for the Craft App Suite"
  homepage "https://github.com/storytold/craft-launcher"

  auto_updates true
end
