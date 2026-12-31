cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.79.0"
  sha256 arm:          "d5fc382ad961a8df25a812630927e1d79f07017cb2e89b1d6a71b40609f56931",
         intel:        "d5fc382ad961a8df25a812630927e1d79f07017cb2e89b1d6a71b40609f56931",
         arm64_linux:  "166c9bc254681ab868202e07b35bfe8605bd5f40fdbb4674c71ccfe386e46546",
         x86_64_linux: "93aa66b212e8a427637c687e0cc15f9717454a656ab1a09aac2988251e9a1942"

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
