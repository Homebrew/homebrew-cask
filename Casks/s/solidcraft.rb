cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.65.0"
  sha256 arm:          "a8ab9ed9434765087cf61031216a5eb9a581e2df372d7d8b8b48f9df1e89237f",
         intel:        "a8ab9ed9434765087cf61031216a5eb9a581e2df372d7d8b8b48f9df1e89237f",
         arm64_linux:  "d9a459a9941fcea69c18771d744b39e328f6859333afc66f1c08b319e7fd6130",
         x86_64_linux: "1599eac587041c22608206cb6972f314f76f76e570969522405ec07f6c00db4e"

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
