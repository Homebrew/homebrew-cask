cask "photocraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.24.5"
  sha256 arm:          "e22a1b9ea39254634a209fa312a88207ed700441df9e69f9a53e954e7a38cd9c",
         intel:        "e22a1b9ea39254634a209fa312a88207ed700441df9e69f9a53e954e7a38cd9c",
         arm64_linux:  "5e1216e4fe02474b831e6ca5778640b8dcfcb3f9064ce10bd83d1302c13462e5",
         x86_64_linux: "61d3b23aaddc0208bfcefbf06b837aefe1c6b67902ebb3659041ca6d282d600c"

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
