cask "materialcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.4.1"
  sha256 arm:          "4ece1977ac21f034b10ac3e751c97349bf2b85e8432464d7714a2e0bd03543ec",
         intel:        "4ece1977ac21f034b10ac3e751c97349bf2b85e8432464d7714a2e0bd03543ec",
         arm64_linux:  "a81760b82ba118665a59013fb49549c4b9851478337520c0ee6efef84292f994",
         x86_64_linux: "d51fbe4034a8220474507222f64d801e26649c8133b3e7b458f3e9758c08b6a1"

  on_macos do
    app "MaterialCraft.app"

    zap trash: "~/Library/Application Support/MaterialCraft"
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
