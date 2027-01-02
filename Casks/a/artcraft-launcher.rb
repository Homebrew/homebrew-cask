cask "artcraft-launcher" do
  arch arm: "aarch64", intel: "x86_64"
  platform_suffix = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.21.3"
  sha256 arm:          "97a86410debffd98fa599d4a8d3420eac5b9fea1273213fa317bff739c98ec63",
         intel:        "97a86410debffd98fa599d4a8d3420eac5b9fea1273213fa317bff739c98ec63",
         arm64_linux:  "04400877c2d720b8431f9ebaf423631fda50d5742a1cc592b80ef9338c0d8eb7",
         x86_64_linux: "fd4ef8babfbea0683ef65f4a0f89958dd1fac2f86df0a8c7c3d3fc20b0439520"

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

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
end
