cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.61.0"
  sha256 arm:          "99490af84a8e98465edcacaeb7bbbf779aedb70a13803ea1d29b91ec2edd15ab",
         intel:        "99490af84a8e98465edcacaeb7bbbf779aedb70a13803ea1d29b91ec2edd15ab",
         arm64_linux:  "924099521499be9e3f3386bb86b04a46dd7239189728a9ddef70e0f27433c0c2",
         x86_64_linux: "5d64033646edbf94a2cee46cd5e9a68e06afd32901d1cac5a74e65c4622b04b2"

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
