cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.69.1"
  sha256 arm:          "60238786263a2645e4f1da3a5a96c10f695c12d1f8df8bac7e3f80a39b672af8",
         intel:        "60238786263a2645e4f1da3a5a96c10f695c12d1f8df8bac7e3f80a39b672af8",
         arm64_linux:  "414c5f79f5cab31b5fc5a0d64ead85e21253b7703b6ffe5284a5720100fd48de",
         x86_64_linux: "33f621aac0e30c13a5b25169bbc1565f0617d0c00cb461b33f13e0aab0472974"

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
