cask "crosspaste" do
  arch arm: "aarch64", intel: "amd64"
  url_end = on_system_conditional macos: "mac-#{arch}.zip", linux: "#{arch}.AppImage"

  version "2.3.2.2845"
  sha256 arm:          "ad79aee2a1d828fce598a9dc0910c9a85a0bca44d470778ec70a263103901099",
         intel:        "44fa6cc8fdd43898dac9905083c4277ace2644177ecb89acad0454bed7870d06",
         arm64_linux:  "e5101616ebbb9300e9177216d1e24a18320a68eebd99bf240524a30144f52e00",
         x86_64_linux: "dec2f331f87a384eb7edaebb0cac00a2c147d02bbdd52983b0a3b2c226115546"

  build_number = version.split(".").last
  on_macos do
    depends_on macos: :sonoma

    app "CrossPaste.app"

    uninstall launchctl: "com.crosspaste.mac"

    zap trash: [
      "~/Library/Application Support/CrossPaste",
      "~/Library/HTTPStorages/com.crosspaste.mac",
      "~/Library/HTTPStorages/com.crosspaste.mac.binarycookies",
      "~/Library/LaunchAgents/com.crosspaste.mac.plist",
      "~/Library/Preferences/com.crosspaste.mac.plist",
    ]
  end
  on_linux do
    app_image "crosspaste-#{version.major_minor_patch}-#{build_number}-#{arch}.AppImage",
              target: "CrossPaste.AppImage"

    zap trash: [
      "~/.config/autostart/crosspaste.desktop",
      "~/.local/share/.crosspaste",
    ]
  end

  url "https://github.com/CrossPaste/crosspaste-desktop/releases/download/#{version}/crosspaste-#{version.major_minor_patch}-#{build_number}-#{url_end}"
  name "CrossPaste"
  desc "Universal Pasteboard Across Devices"
  homepage "https://crosspaste.com/en/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
