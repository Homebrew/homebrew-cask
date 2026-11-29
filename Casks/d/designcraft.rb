cask "designcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.22.0"
  sha256 arm:          "46ad9c9826ec5915d4682d22b5add6dab96e34b4b1ae77bdaec2284412dd3443",
         intel:        "46ad9c9826ec5915d4682d22b5add6dab96e34b4b1ae77bdaec2284412dd3443",
         arm64_linux:  "edce6504ae81846c10c4a28533cde6539ff3484cf69fe767d011dad7835efbd9",
         x86_64_linux: "f848d467e462c408dcab166d70f4c1b4a847cc0d2975e593441f03d752a7efa4"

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
