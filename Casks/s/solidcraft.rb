cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.64.0"
  sha256 arm:          "b9bdcbe17f6b481494e4437ef77734c94e1f99aa196edd1eff50328498cdf77d",
         intel:        "b9bdcbe17f6b481494e4437ef77734c94e1f99aa196edd1eff50328498cdf77d",
         arm64_linux:  "54e6611ffb4a9a470350bcd186fc745884b3f60e9a4b18ff31becd83f4508aed",
         x86_64_linux: "47ecc6454de055b21a25f342b03d3323eca57b1b415eeade6cac952ae476738b"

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
