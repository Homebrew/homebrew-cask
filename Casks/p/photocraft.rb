cask "photocraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.24.2"
  sha256 arm:          "d2356506df1532cc2f50e6f672c97cccc5cd84a23d8c80da5cb6e08502a77186",
         intel:        "d2356506df1532cc2f50e6f672c97cccc5cd84a23d8c80da5cb6e08502a77186",
         arm64_linux:  "5580c2fda2f0525a99b037ed3de42e59684164ff2dec7bdd73a5d559a706bd19",
         x86_64_linux: "1fc58dafa598d0ae0a94ee36f17dace501c386d805e4e684fc006cf18a35d25a"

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
