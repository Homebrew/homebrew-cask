cask "crosspaste" do
  arch arm: "arm64", intel: "x86_64"
  os macos: "CrossPaste", linux: "crosspaste"
  url_end = on_system_conditional macos: "macos-universal.dmg", linux: "linux-#{arch}.AppImage"

  version "3.0.0.3190"
  sha256 arm:          "6895fc1d3724f8b39370a532615c3fe523e09b736a21ddd13a7f8f07d68a498b",
         intel:        "6895fc1d3724f8b39370a532615c3fe523e09b736a21ddd13a7f8f07d68a498b",
         arm64_linux:  "4e6699a9dcfeb30a396b0874de091802340e8b67cb29863e0aff5dd13e7a1d0f",
         x86_64_linux: "8b1b78ad234a0d687ce91e2451c62736783db3fa6ea53ef0cd8c80bcafc1940d"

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
