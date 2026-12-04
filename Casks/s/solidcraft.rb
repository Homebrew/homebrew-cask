cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.55.0"
  sha256 arm:          "821bba7df3a24f9fc2ea2e03914d0a86c89720d4203813fa5e079045b24f4274",
         intel:        "821bba7df3a24f9fc2ea2e03914d0a86c89720d4203813fa5e079045b24f4274",
         arm64_linux:  "32e8fe37f88b93628ca630ebb543ce964baa27889c568ea1ddcc29a6d4b16f7f",
         x86_64_linux: "4cc1730380ef238b53f91cabfa125a10d3deeed9721ebdac9bb08e39682ba5d2"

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
