cask "esphome-device-builder" do
  os macos: "dmg", linux: "AppImage"

  version "1.3.0"
  sha256 arm:          "9e622b603a568d811aa85ef5eb33b4ee2cbc683f1a1cb23357e134579dc44b37",
         intel:        "acffc8a69c078fb53b66906603d6c1aa623ecf9aa3657246d40a1f0fbf4456d3",
         arm64_linux:  "08eb9f04a9bea5510d01baaf3f5437e8fdfce9a21f74c43f95f76a0f0441d8fe",
         x86_64_linux: "835fe04e25d7bc73ae33f7408cd6cf92f3e74f996008d6d0a796583e2d0a7ff7"

  on_macos do
    arch arm: "aarch64", intel: "x64"

    auto_updates true

    app "ESPHome Device Builder.app"
    binary "#{appdir}/ESPHome Device Builder.app/Contents/MacOS/esphome-desktop"

    uninstall quit:  "io.esphome.builder",
              trash: "~/Library/LaunchAgents/ESPHome Device Builder.plist"

    zap trash: "~/Library/Application Support/io.esphome.builder"
  end
  on_linux do
    arch arm: "aarch64", intel: "amd64"

    app_image "ESPHome.Device.Builder_#{version}_#{arch}.AppImage", target: "ESPHome Device Builder.AppImage"

    zap trash: "~/.local/share/io.esphome.builder"
  end

  url "https://github.com/esphome/esphome-desktop/releases/download/v#{version}/ESPHome.Device.Builder_#{version}_#{arch}.#{os}"
  name "ESPHome Device Builder"
  desc "Desktop app to create, edit and install your ESPHome device configurations"
  homepage "https://desktop.esphome.io/"

  livecheck do
    url "https://github.com/esphome/esphome-desktop/releases/latest/download/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end
end
