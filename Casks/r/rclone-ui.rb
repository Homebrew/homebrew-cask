cask "rclone-ui" do
  arch arm:   on_system_conditional(macos: "arm64", linux: "aarch64"),
       intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "4.0.0"
  sha256 arm:          "22ccdac4323e682246921fb24c9be6b20eaebb31c02a8f13d0945812e4568249",
         intel:        "47a0daace7d744ed58ff68ff5cee4e376924887c9d6e2731af476b29abfc8ffe",
         arm64_linux:  "ccd80420838e3a3a406e2a240e9a71b580732dabe50f6e5b11961dce6bd736f1",
         x86_64_linux: "61424fb4821a77b3a57ea0357c25e8a4c58d2e8b96a533a6a39c48e825688f4c"

  on_macos do
    depends_on macos: :monterey

    app "Rclone UI.app"

    uninstall launchctl: "org.rclone.ui",
              quit:      "org.rclone.ui"

    zap trash: [
      "~/Library/Application Support/*.rclone.ui",
      "~/Library/Caches/*.rclone.ui",
      "~/Library/HTTPStorages/*.rclone.ui.binarycookies",
      "~/Library/LaunchAgents/org.rclone.ui.plist",
      "~/Library/Logs/*.rclone.ui",
      "~/Library/Preferences/*.rclone.ui.plist",
      "~/Library/Saved Application State/*.rclone.ui.savedState",
      "~/Library/WebKit/*.rclone.ui",
    ]
  end
  on_linux do
    app_image "Rclone-UI-linux-#{arch}.AppImage", target: "Rclone UI.AppImage"

    zap trash: [
      "~/.cache/*.rclone.ui",
      "~/.config/*.rclone.ui",
      "~/.config/autostart/org.rclone.ui.desktop",
      "~/.local/share/*.rclone.ui",
      "~/.local/share/applications/org.rclone.ui-handler.desktop",
    ]
  end

  url "https://github.com/rclone/rclone-ui/releases/download/v#{version}/Rclone-UI-#{os}-#{arch}.#{url_end}"
  name "Rclone UI"
  desc "GUI for Rclone"
  homepage "https://github.com/rclone/rclone-ui"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
