cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.80.0"
  sha256 arm:          "7fb10a80cf789bd08cc75b06b58b84e11c543410200a2ef050c1feffdc4aa997",
         intel:        "7fb10a80cf789bd08cc75b06b58b84e11c543410200a2ef050c1feffdc4aa997",
         arm64_linux:  "63eecdab6f69d806130b0471fbff3176983241a1391fa184db4c8741278789f5",
         x86_64_linux: "282658df3e3c62e397dffa8478c79ecc7f03de5a254769152911f24964578070"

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
