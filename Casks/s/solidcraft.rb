cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.63.0"
  sha256 arm:          "34b3871976d9f3fdcb3b225cfb4e33038f5dc020ae5693b268e6e9bf4145dbdb",
         intel:        "34b3871976d9f3fdcb3b225cfb4e33038f5dc020ae5693b268e6e9bf4145dbdb",
         arm64_linux:  "33de88d3a034f93b1a8dd2ca529146bcd5ef0efc0553bdfac888c3636dae479a",
         x86_64_linux: "3546fcdd923fa2d2d331b3101209262dae5b12fa344d858aa8d68d2298c5d2f4"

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
