cask "lightcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.22.0"
  sha256 arm:          "296583a9771d5c14525d32a43f70275699303a6910774f49f14e4dcaf31a8c24",
         intel:        "296583a9771d5c14525d32a43f70275699303a6910774f49f14e4dcaf31a8c24",
         arm64_linux:  "c2b0249c4923b0b0c9ad7d5d102cff13c9e6690c749b62d96709a28de145744f",
         x86_64_linux: "ffcc2c93c821a49aea5daf3fe16e4925055d051889822e58ab115aee1aa381d3"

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
