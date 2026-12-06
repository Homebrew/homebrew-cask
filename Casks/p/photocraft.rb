cask "photocraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.24.1"
  sha256 arm:          "42f821625362b33d9c8877e8af6602efc8af1ba912963dbe8dc0b168c262310d",
         intel:        "42f821625362b33d9c8877e8af6602efc8af1ba912963dbe8dc0b168c262310d",
         arm64_linux:  "96100e20a956254bf777a69cfa0296d84dfd6ad832a7a65d866dac79338e41f6",
         x86_64_linux: "f31f5cbb8f806f1e29e7989b0065338891e9b5ebb6cdfbf15001f92035c6ce15"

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
