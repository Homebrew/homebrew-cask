cask "quiver" do
  os macos: "universal.dmg", linux: "amd64.AppImage"

  version "4.2.0"
  sha256 arm:          "079427d0b56e2069278e1dec8f1e0fb71774869a5201f618f835b5adc9310943",
         intel:        "079427d0b56e2069278e1dec8f1e0fb71774869a5201f618f835b5adc9310943",
         x86_64_linux: "00ccc6eeeb23008d52d9cec58e6b22366bbc2aa09863c7e68abadacec42a8431"

  on_macos do
    app "Quiver Launcher.app"

    zap trash: [
      "~/Library/Application Support/com.quiverlauncher.app",
      "~/Library/Caches/com.quiverlauncher.app",
      "~/Library/Preferences/com.quiverlauncher.app.plist",
      "~/Library/Saved Application State/com.quiverlauncher.app.savedState",
      "~/Library/WebKit/com.quiverlauncher.app",
    ]
  end
  on_linux do
    app_image "QuiverLauncher_#{version}_amd64.AppImage", target: "Quiver Launcher.AppImage"

    zap trash: [
      "~/.cache/com.quiverlauncher.app",
      "~/.config/com.quiverlauncher.app",
      "~/.local/share/com.quiverlauncher.app",
    ]
  end

  url "https://github.com/tgeorgiadis/quiver-launcher/releases/download/v#{version}/QuiverLauncher_#{version}_#{os}",
      verified: "github.com/tgeorgiadis/quiver-launcher/"
  name "Quiver Launcher"
  desc "Launcher for installing, updating and playing PC ports and recompilations"
  homepage "https://quiverlauncher.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
