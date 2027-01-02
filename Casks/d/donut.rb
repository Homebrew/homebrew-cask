cask "donut" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "dmg", linux: "AppImage"

  sha256 arm:          "f395c1157536c89d5a72c24a84f49f8e43eed1eb5c8a3396efe4723d148af632",
         intel:        "082ee5c53582b54f6e8df010860b7444011351bcc21d604b459707779451fa1c",
         arm64_linux:  "dbe36f14f4331949b4a1327f0307eb721138be25b84e4e3f1c43008f8475aeab",
         x86_64_linux: "2851eecd94deb6e7c67579c3f9b253f9ea068265253755c013df958ec266279f"

  on_macos do
    on_arm do
      version "0.39.0"

      livecheck do
        url :url
        strategy :github_latest
      end
    end
    on_intel do
      version "0.33.0"

      livecheck do
        skip "Legacy version"
      end

      deprecate! date: "2026-10-15", because: :discontinued
    end

    app "Donut.app"

    uninstall quit: "com.donutbrowser"

    zap trash: [
      "~/Library/Application Support/com.donutbrowser.Donut-Browser",
      "~/Library/Application Support/DonutBrowser",
      "~/Library/Caches/com.donutbrowser",
      "~/Library/Caches/DonutBrowser",
      "~/Library/LaunchAgents/com.donutbrowser.daemon.plist",
      "~/Library/Logs/com.donutbrowser",
      "~/Library/Preferences/com.donutbrowser.plist",
      "~/Library/WebKit/com.donutbrowser",
    ]
  end
  on_linux do
    version "0.39.0"

    livecheck do
      url :url
      strategy :github_latest
    end

    app_image "Donut_#{version}_#{arch}.AppImage", target: "Donut.AppImage"

    zap trash: [
      "~/.cache/DonutBrowser",
      "~/.local/share/com.donutbrowser",
      "~/.local/share/DonutBrowser",
    ]
  end

  url "https://github.com/zhom/donutbrowser/releases/download/v#{version}/Donut_#{version}_#{arch}.#{os}"
  name "Donut Browser"
  desc "Anti-detect web browser"
  homepage "https://donutbrowser.com/"

  auto_updates true
  conflicts_with cask: "donut@nightly"
end
