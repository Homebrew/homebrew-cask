cask "wox" do
  arch arm: "arm64", intel: "amd64"
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.5.2"
  sha256 arm:          "b366c0a30276bc3ec876a9bac787e5c7c1d31c0b5e873cc0896da2c7f5eff3ad",
         intel:        "aca9cdb0466a1e09cf6c965c3f76c70185f5b49d5e4b859aa648a7e4ebc9fa12",
         x86_64_linux: "16a8f1e5350d17057ba7191f2b760415430c50d86f62f89141fa4fa48bd0eabb"

  on_macos do
    depends_on macos: :monterey

    app "Wox.app"

    zap trash: [
      "~/.wox",
      "~/Library/Preferences/com.github.wox.plist",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "wox-linux-#{arch}.AppImage", target: "Wox.AppImage"

    zap trash: [
      "~/.config/autostart/io.github.WoxLauncher.Wox.desktop",
      "~/.local/share/icons/hicolor/256x256/apps/io.github.WoxLauncher.Wox.png",
      "~/.local/share/mime/packages/io.github.WoxLauncher.Wox.xml",
      "~/.wox",
    ]
  end

  url "https://github.com/Wox-launcher/Wox/releases/download/v#{version}/wox-#{os}-#{arch}.#{url_end}"
  name "Wox"
  desc "Launcher tool"
  homepage "https://github.com/Wox-launcher/Wox"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
