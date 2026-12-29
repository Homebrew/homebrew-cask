cask "photocraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.25.0"
  sha256 arm:          "d12736c12a3a2b8b6631437cef6f0317d7451f70b9eac14d2d82d95f8fe93c37",
         intel:        "d12736c12a3a2b8b6631437cef6f0317d7451f70b9eac14d2d82d95f8fe93c37",
         arm64_linux:  "084f72297f5b5dea5f55642f0640642eeca042f76a7e3341c200db9b86b5e6dc",
         x86_64_linux: "0df75b78da252b2f184d140d2aef1b9c392330105d2296c39889fabb0663d3db"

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
    strategy :github_latest
  end
end
