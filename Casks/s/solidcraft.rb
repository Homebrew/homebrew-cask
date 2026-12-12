cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.62.0"
  sha256 arm:          "386404a71727936eedd6f0b39aa0a2f8f9a2c8f4aa8dbcf2ebfde3b4460cb5cd",
         intel:        "386404a71727936eedd6f0b39aa0a2f8f9a2c8f4aa8dbcf2ebfde3b4460cb5cd",
         arm64_linux:  "5d960d41350b2d0bba7b47a2366f13f3e257307e1680ca0799f010c5f4478005",
         x86_64_linux: "3a2d00d02f533f6aef653a9d950e8b3a590da0cac5448994a194e6285a30a638"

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
