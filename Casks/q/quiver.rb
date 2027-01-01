cask "quiver" do
  arch arm: "aarch64", intel: "amd64"
  os macos: "universal.dmg", linux: "#{arch}.AppImage"

  version "4.4.1"
  sha256 arm:          "6ac527ad34723e01723b12454b28a7f5ef5eba5696be8fa6b615533760bfff9e",
         intel:        "6ac527ad34723e01723b12454b28a7f5ef5eba5696be8fa6b615533760bfff9e",
         arm64_linux:  "547ace13a36ab77316e3a14ccedb7a4c98021be471f2bcd477e014ee45690d9e",
         x86_64_linux: "0b80d7f3b3ff894714b6a9349d86fadb5aaab0755c8365745d94f692552a11e3"

  on_macos do
    app "Quiver Launcher.app"

    zap trash: [
          "~/Library/Application Support/com.quiverlauncher.app/backups",
          "~/Library/Application Support/com.quiverlauncher.app/catalog.json",
          "~/Library/Application Support/com.quiverlauncher.app/collections.json",
          "~/Library/Application Support/com.quiverlauncher.app/game-logs",
          "~/Library/Application Support/com.quiverlauncher.app/installs.json",
          "~/Library/Application Support/com.quiverlauncher.app/library-art",
          "~/Library/Application Support/com.quiverlauncher.app/library.json",
          "~/Library/Application Support/com.quiverlauncher.app/moves.json",
          "~/Library/Application Support/com.quiverlauncher.app/port-prepared.json",
          "~/Library/Application Support/com.quiverlauncher.app/port-settings.json",
          "~/Library/Application Support/com.quiverlauncher.app/quiver.log",
          "~/Library/Application Support/com.quiverlauncher.app/settings.json",
          "~/Library/Application Support/com.quiverlauncher.app/shortcuts.json",
          "~/Library/Application Support/com.quiverlauncher.app/window.json",
          "~/Library/Caches/com.quiverlauncher.app",
          "~/Library/Preferences/com.quiverlauncher.app.plist",
          "~/Library/Saved Application State/com.quiverlauncher.app.savedState",
          "~/Library/WebKit/com.quiverlauncher.app",
        ],
        rmdir: "~/Library/Application Support/com.quiverlauncher.app"
  end
  on_linux do
    app_image "QuiverLauncher_#{version}_#{arch}.AppImage", target: "Quiver Launcher.AppImage"

    zap trash: [
          "~/.cache/com.quiverlauncher.app",
          "~/.config/com.quiverlauncher.app",
          "~/.local/share/applications/com.quiverlauncher.app-links.desktop",
          "~/.local/share/com.quiverlauncher.app/backups",
          "~/.local/share/com.quiverlauncher.app/catalog.json",
          "~/.local/share/com.quiverlauncher.app/collections.json",
          "~/.local/share/com.quiverlauncher.app/game-logs",
          "~/.local/share/com.quiverlauncher.app/installs.json",
          "~/.local/share/com.quiverlauncher.app/library-art",
          "~/.local/share/com.quiverlauncher.app/library.json",
          "~/.local/share/com.quiverlauncher.app/moves.json",
          "~/.local/share/com.quiverlauncher.app/port-prepared.json",
          "~/.local/share/com.quiverlauncher.app/port-settings.json",
          "~/.local/share/com.quiverlauncher.app/quiver.log",
          "~/.local/share/com.quiverlauncher.app/settings.json",
          "~/.local/share/com.quiverlauncher.app/shortcuts.json",
          "~/.local/share/com.quiverlauncher.app/window.json",
        ],
        rmdir: "~/.local/share/com.quiverlauncher.app"
  end

  url "https://github.com/QuiverLauncher/quiver-launcher/releases/download/v#{version}/QuiverLauncher_#{version}_#{os}"
  name "Quiver Launcher"
  desc "Launcher for PC game ports and recompilations"
  homepage "https://quiverlauncher.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
end
