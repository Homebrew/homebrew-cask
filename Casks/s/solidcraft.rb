cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.78.0"
  sha256 arm:          "0a5428b46a8ecfd7ddaba6b03f370d1cac5e93eed70b06b47cce3c0b948c649d",
         intel:        "0a5428b46a8ecfd7ddaba6b03f370d1cac5e93eed70b06b47cce3c0b948c649d",
         arm64_linux:  "fa27eee5d7785764a1cffbf13247d417b4bcac44a95d77f706575168ee1e6602",
         x86_64_linux: "e237983ed897cb36d815959365d0f4698c445935164cebdce2b384939dfd6861"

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
