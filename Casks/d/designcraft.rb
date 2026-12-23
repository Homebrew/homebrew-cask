cask "designcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.23.0"
  sha256 arm:          "6a9480ac3f2366fb10fc6c6adfa3df12ffe99981cd3c44d817b0a47e52bd2a75",
         intel:        "6a9480ac3f2366fb10fc6c6adfa3df12ffe99981cd3c44d817b0a47e52bd2a75",
         arm64_linux:  "babe958b40677412472bba0bb2171d231bbc7d5ff4681c5d31032e666deadc48",
         x86_64_linux: "b654d12d032decf5a33d5ed9a06dd8843bf966318c1c712d74fc5b55cbd80d26"

  on_macos do
    app "DesignCraft.app"

    zap trash: "~/Library/Application Support/DesignCraft"
  end
  on_linux do
    app_image "designcraft-#{version}-linux-#{arch}.AppImage", target: "DesignCraft.AppImage"

    zap trash: [
      "~/.config/designcraft",
      "~/.local/share/designcraft",
    ]
  end

  url "https://github.com/storytold/designcraft/releases/download/v#{version}/designcraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "DesignCraft"
  desc "Page layout and publishing tool"
  homepage "https://getartcraft.com/apps/designcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
