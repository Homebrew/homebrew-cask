cask "photocraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.24.3"
  sha256 arm:          "d6da628a26a35c45874c2591ec8c32beb9c790190618b09cc8a9f73d5d196853",
         intel:        "d6da628a26a35c45874c2591ec8c32beb9c790190618b09cc8a9f73d5d196853",
         arm64_linux:  "7cc0bbafb6cc79d377cbc968ea385ada2916f01b9010facefcd04f10d530a78b",
         x86_64_linux: "d1b2cc99ccabc8f9633f982df79fa7d16a93120ab6b7104b5256d07405ac6cb7"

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
