cask "lightcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.23.0"
  sha256 arm:          "02b3d91b4cdc409cf423a0443906f275ee26993ee2705254f303dd2a001b5dc1",
         intel:        "02b3d91b4cdc409cf423a0443906f275ee26993ee2705254f303dd2a001b5dc1",
         arm64_linux:  "feb453d6b30111f259e9192d5a1789e77b41b0e33aba4ffc04f73533b8c4e84d",
         x86_64_linux: "3ff667803365f92868a20ca3ae9f71fbb3de51c36f677cf62eea96bfde123606"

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
