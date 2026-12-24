cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.71.0"
  sha256 arm:          "3bf229801f5eb9a6d8e5e4c3789bbe291ca72204222f0f0bd055aad9fbba5e04",
         intel:        "3bf229801f5eb9a6d8e5e4c3789bbe291ca72204222f0f0bd055aad9fbba5e04",
         arm64_linux:  "952a77186595fa2ff99c29ff3c2c50d803cce8115cbdc42438a4a7dbed9cb9ee",
         x86_64_linux: "9f12e440de1aeec9bbe777cd158977c1108e4d10d3d70c5f0bc1bb03e2825851"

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
