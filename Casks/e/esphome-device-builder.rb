cask "esphome-device-builder" do
  os macos: "dmg", linux: "AppImage"

  version "1.4.0"
  sha256 arm:          "ad72ec0eda7e771a2f0ef6ea2ee6cdbe8032d776cdca774fd51998c5951b1322",
         intel:        "19bb8b7ef27f31e64c07c40de3ba3c074079d7ed8e9fa903b7f0265b7de1b950",
         arm64_linux:  "0c6326c63dae0ce44c7211d20c95f706b5440b3f41f8d1ef0b3162f9342bb93e",
         x86_64_linux: "2493c81adb1eeae70cdf0be97ad76df4e1a4448351a359da91daa59cd33861be"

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
