cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.73.0"
  sha256 arm:          "fad06f7d0b01028a48e7966b39c22cea7c85b44717f9743b243fcf38c0ffa6a5",
         intel:        "fad06f7d0b01028a48e7966b39c22cea7c85b44717f9743b243fcf38c0ffa6a5",
         arm64_linux:  "1a361342c895286852efc58041a41564c5fb775bbfbf0a9cabbc06b46901b869",
         x86_64_linux: "7b3d51f00082ad49780db0f9deb23f931f41c5ac0806f51dc2491e6c29d1a805"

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
