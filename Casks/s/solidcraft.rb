cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.60.1"
  sha256 arm:          "d127bba8b62667e343c5e5ab58a796861b3c3a67b035a1a11e6228b8c1ccfccd",
         intel:        "d127bba8b62667e343c5e5ab58a796861b3c3a67b035a1a11e6228b8c1ccfccd",
         arm64_linux:  "c153f7942a6f60704ba248f9b2cc681b1a5f689d55e464615bb6667507ab6d6d",
         x86_64_linux: "4bf864fb0924e36198235af93cfdd3be9c1bb93be161c20433a17dcbbf6255d5"

  on_macos do
    app "SolidCraft.app"

    zap trash: [
      "~/Library/Application Support/SolidCraft",
      "~/Library/Caches/SolidCraft",
      "~/Library/Preferences/ai.storyteller.solidcraft.plist",
      "~/Library/Preferences/io.tangencylabs.solidcraft.plist",
    ]
  end
  on_linux do
    app_image "solidcraft-#{version}-linux-#{arch}.AppImage", target: "SolidCraft.AppImage"

    zap trash: "~/.local/share/solidcraft"
  end

  url "https://github.com/tangency-labs/solidcraft/releases/download/v#{version}/solidcraft-#{version}-#{url_end}"
  name "SolidCraft"
  desc "Parametric 3D CAD modeller"
  homepage "https://solidcraft.io/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
