cask "wox" do
  arch arm: "arm64", intel: "amd64"
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.5.3"
  sha256 arm:          "7a4e571dd387255b3b14e2a8b0815a6edf207c444cbc2fbd95ce56fd385727b2",
         intel:        "a2cc8064afe2ba0c5c3121c83bbbbcb8622c7d3d1a24846560701890cf9b0e08",
         x86_64_linux: "2696222b16bc4dcc8c797d03fe964112391ebea49aa697f0871274948478dc0b"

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
