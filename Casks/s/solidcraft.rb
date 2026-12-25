cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.72.0"
  sha256 arm:          "a495715156cc7fcc84cbf66d7f3a3aa8d3a848da1d0b1e02d7c8c509cb1300f1",
         intel:        "a495715156cc7fcc84cbf66d7f3a3aa8d3a848da1d0b1e02d7c8c509cb1300f1",
         arm64_linux:  "ef41193506986e3ea051ffc2b9a4782f908c7e25124cd2c3d11438c32748bde0",
         x86_64_linux: "36f8924ac0a4c47d9ccfd3b9fcbef2289f80ba77c30d433717e03d29c77228e8"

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
