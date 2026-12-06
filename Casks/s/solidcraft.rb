cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.56.0"
  sha256 arm:          "34fd9547165677ac017d9a88fc0793c4601c8dc50930da3617e689a4630891b8",
         intel:        "34fd9547165677ac017d9a88fc0793c4601c8dc50930da3617e689a4630891b8",
         arm64_linux:  "22f7f49332fa9a7e120d10c2f12127dbd9b76b2771561b826f5a5e3583a9f84a",
         x86_64_linux: "68ba164bebddcab3b8b5e33175b9c73db57dc6bdd5441129a55bad102f38f838"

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
