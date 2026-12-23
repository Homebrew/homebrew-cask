cask "wox" do
  arch arm: "arm64", intel: "amd64"
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.5.4"
  sha256 arm:          "4fd29627e7c21876d07f576b242ffb0d81cb44fc7eb88ffacd20f79d128ad09f",
         intel:        "b0392db81a9f3d549bb07f7ed6c3a7e25d08da5d93fd45796be63cd299d20e02",
         x86_64_linux: "900e96c9c3c44af2ca425413f78f9d4e72f616ca9018f5cb744eb52697beebb4"

  on_macos do
    depends_on macos: :ventura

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
