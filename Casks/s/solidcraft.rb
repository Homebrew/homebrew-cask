cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.76.0"
  sha256 arm:          "66f075e831ceb6a0d87a8c01884b04186519a8cc0010ad1b8b61d88ba3237e36",
         intel:        "66f075e831ceb6a0d87a8c01884b04186519a8cc0010ad1b8b61d88ba3237e36",
         arm64_linux:  "92915a629c3a97b095ad419b30536cfa1b0b48746cbe47c5aacab6cc41c37598",
         x86_64_linux: "ba66dfad294ac9ec1f88c8a998f833f6f1fef36dbfe58e755e0d98cefb76988b"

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
