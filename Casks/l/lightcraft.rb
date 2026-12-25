cask "lightcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.24.0"
  sha256 arm:          "f8380c7fade46c69812e5a6e338481cbd492ead479fcacf48087a82023625602",
         intel:        "f8380c7fade46c69812e5a6e338481cbd492ead479fcacf48087a82023625602",
         arm64_linux:  "54cb43fe473c3bd7a97a172769abac87fe76c9953bddabe3a284689e1339de08",
         x86_64_linux: "b6be2fcf5debfd1b242b2b947c385c8eaea4e1b643c44dce1c3e60604e31ec89"

  on_macos do
    app "LightCraft.app"

    zap trash: [
      "~/Library/Application Support/LightCraft",
      "~/Library/Preferences/ai.storyteller.lightcraft.plist",
    ]
  end
  on_linux do
    app_image "lightcraft-#{version}-linux-#{arch}.AppImage", target: "LightCraft.AppImage"

    zap trash: "~/.config/lightcraft"
  end

  url "https://github.com/storytold/lightcraft/releases/download/v#{version}/lightcraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "LightCraft"
  desc "Photo library manager and raw image developer"
  homepage "https://getartcraft.com/apps/lightcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
