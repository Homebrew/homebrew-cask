cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.54.1"
  sha256 arm:          "913d96d0c3de2d4ad7b6994c4c7c7c41fb2eea3209c9a464c8bf20ef5ae450d5",
         intel:        "913d96d0c3de2d4ad7b6994c4c7c7c41fb2eea3209c9a464c8bf20ef5ae450d5",
         arm64_linux:  "43abbe183964f29e4369ed3cadce981390645796c40a473fd643bda5af9aa7f7",
         x86_64_linux: "14f0ae04c64d41be1417f8cd52cf53b07d88631bdaeb7ef1303c1e57a5e5d2db"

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
