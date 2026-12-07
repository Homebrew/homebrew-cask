cask "wox" do
  arch arm: "arm64", intel: "amd64"
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.5.1"
  sha256 arm:          "7d18207c5ec0976360cd407a87f28d1c3314b7a8c7a6116e9324c53412421a19",
         intel:        "eb8e29f7b489925633cafb69f2e4be52807cb860981913b516c84a5c6c3960ab",
         x86_64_linux: "45ee3905cc3d4f7571a43eb935f75dbb53ef8492cbea8ef67359ccb5e2f2a500"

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
