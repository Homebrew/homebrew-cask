cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.53.0"
  sha256 arm:          "f00be7dec2ece4381f319177c9574fba7bed1ccefa5d876ba63d26f689dbedaa",
         intel:        "f00be7dec2ece4381f319177c9574fba7bed1ccefa5d876ba63d26f689dbedaa",
         arm64_linux:  "df97e387731a00235ef75fc2462652179932eeaa0d7a9ec7f7553345d3371789",
         x86_64_linux: "55073806ae80d80a333d8bd78b2f066bb2cbdc406efa1ba4681e104eca2dde8b"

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
