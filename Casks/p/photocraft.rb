cask "photocraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.24.4"
  sha256 arm:          "32b91f22983d69f8e74eaa7c5545bb5ebd5568cbb9ac24fb114b7876b54c93e6",
         intel:        "32b91f22983d69f8e74eaa7c5545bb5ebd5568cbb9ac24fb114b7876b54c93e6",
         arm64_linux:  "fa85534ac2f51153b3c8e567369bf643202af5cb81e61be9bee8929892970e58",
         x86_64_linux: "f0ee15cde4ca3b9882477d26b6e7445905ee830ebf71e2d6a98f526a674a2c27"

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
