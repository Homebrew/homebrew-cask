cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.68.0"
  sha256 arm:          "2f1fdf4069708cfd3f762c99edf88488d906ff494452a3d6393a0741c091562b",
         intel:        "2f1fdf4069708cfd3f762c99edf88488d906ff494452a3d6393a0741c091562b",
         arm64_linux:  "92147ba78089955c366a68be74896513b332566269e5b6e268505b9543804df9",
         x86_64_linux: "3e7f92982ee91febe215a12313362f5d113a2601ed0f09aa13f6c016ad5039e3"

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
