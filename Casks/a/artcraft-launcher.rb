cask "artcraft-launcher" do
  arch arm: "aarch64", intel: "x86_64"
  platform_suffix = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.20.7"
  sha256 arm:          "6e0c50058ea6ee8a4d2a6ec0415958290e11636fcb733c8abf25cc75e3cd8f1b",
         intel:        "6e0c50058ea6ee8a4d2a6ec0415958290e11636fcb733c8abf25cc75e3cd8f1b",
         arm64_linux:  "af7a07bfaed8db7005f420cf0359086b654b211ffacc4a72cfcd4f980a5a5695",
         x86_64_linux: "01a440781d586a58c55624e7e8b1536d13ddc4339f1debb396d76baf7ca79c42"

  on_macos do
    app "ArtCraft Launcher.app"

    uninstall quit: "ai.storyteller.artcraft-launcher"

    zap trash: [
      "~/Library/Application Support/ai.storyteller.artcraft-launcher",
      "~/Library/Application Support/ArtCraft Launcher",
      "~/Library/Caches/ArtCraft Launcher",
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
