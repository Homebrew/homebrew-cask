cask "materialcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.5.0"
  sha256 arm:          "a471ee23105a7d18f8a1805f9beb72c74793fbb1ed4e6a2b8f9d506893f25191",
         intel:        "a471ee23105a7d18f8a1805f9beb72c74793fbb1ed4e6a2b8f9d506893f25191",
         arm64_linux:  "4ca3d08eb9c098ac35db6df8a3471bdd1fa7fa949990b2513878690aebc1b45a",
         x86_64_linux: "1cc3939966d9bcbd780838d539ceaca740cc74a67fa2b465869cb50f89a4d1c0"

  on_macos do
    app "MaterialCraft.app"

    zap trash: [
      "~/Library/Application Support/MaterialCraft",
      "~/Library/Caches/materialcraft",
    ]
  end
  on_linux do
    app_image "materialcraft-#{version}-linux-#{arch}.AppImage", target: "MaterialCraft.AppImage"

    zap trash: [
      "~/.local/share/icons/hicolor/*/apps/ai.storyteller.materialcraft.*",
      "~/.local/share/materialcraft",
    ]
  end

  url "https://github.com/storytold/materialcraft/releases/download/v#{version}/materialcraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "MaterialCraft"
  desc "Node-based procedural material designer"
  homepage "https://getartcraft.com/apps/materialcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
