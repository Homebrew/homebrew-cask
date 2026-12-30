cask "crosspaste" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "CrossPaste", linux: "crosspaste"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "3.0.1.3231"
  sha256 arm:          "f7fc8a73278695c5bfefc543a8c25e84173aabebcd9e88bccc8f4d9773d4b0d7",
         intel:        "f7fc8a73278695c5bfefc543a8c25e84173aabebcd9e88bccc8f4d9773d4b0d7",
         arm64_linux:  "7bd38bb58523cce05b000ca1742c81a30e0139053da2191b4d3c452556c768eb",
         x86_64_linux: "f8a4ff4480c89e4a250a959911674d43902eedf3b70663cf75c6637bd16d209c"

  on_macos do
    auto_updates true
    depends_on macos: :sonoma

    app "CrossPaste.app"

    uninstall launchctl: "com.crosspaste.mac",
              quit:      "com.crosspaste.mac"

    zap trash: [
      "~/Library/Application Support/CrossPaste",
      "~/Library/Caches/com.crosspaste.mac",
      "~/Library/HTTPStorages/com.crosspaste.mac",
      "~/Library/HTTPStorages/com.crosspaste.mac.binarycookies",
      "~/Library/LaunchAgents/com.crosspaste.mac.plist",
      "~/Library/Preferences/com.crosspaste.mac.plist",
    ]
  end
  on_linux do
    app_image "crosspaste-#{version.major_minor_patch}-linux-#{arch}.AppImage",
              target: "CrossPaste.AppImage"

    zap trash: [
      "~/.cache/crosspaste",
      "~/.config/autostart/crosspaste.desktop",
      "~/.local/share/.crosspaste",
    ]
  end

  url "https://github.com/CrossPaste/crosspaste-desktop/releases/download/#{version}/#{os}-#{version.major_minor_patch}-#{url_end}"
  name "CrossPaste"
  desc "Universal Pasteboard Across Devices"
  homepage "https://crosspaste.com/en/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
