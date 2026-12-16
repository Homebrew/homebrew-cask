cask "solidcraft" do
  arch arm: "aarch64", intel: "x86_64"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "0.66.0"
  sha256 arm:          "2af5f721958c5d0e3fdcbf9c98178d0f1925b20d3337d507c507d89d179ee537",
         intel:        "2af5f721958c5d0e3fdcbf9c98178d0f1925b20d3337d507c507d89d179ee537",
         arm64_linux:  "a13418697ac348aa849b63aa9cadec6fc3b6d5a4106cfcebe2451a24a37e7a16",
         x86_64_linux: "48fee70cdc127a741919b9ff8473a76ea4aef027f4d56b561b63bc6ae08a5db1"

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
