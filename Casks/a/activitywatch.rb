cask "activitywatch" do
  arch arm: "arm64", intel: "x86_64"

  version "0.14.6"
  sha256 arm:          "7368a1dba17d4112a19b10ebc63eed72a662fcc92c64da68023290051ffcab28",
         intel:        "718cfffaadbf3f3290348a2d7bd696e979d3a14fbe0ca592f0ea8d5a340578cf",
         x86_64_linux: "0f556463bed0235df55d7567027f09c7753269f56d1622ce4aad1b4156944ff4"

  on_macos do
    url "https://github.com/ActivityWatch/activitywatch/releases/download/v#{version}/activitywatch-v#{version}-macos-#{arch}.dmg"

    app "ActivityWatch.app"

    uninstall quit: "net.activitywatch.ActivityWatch"

    zap trash: [
      "~/Library/Application Support/activitywatch",
      "~/Library/Caches/activitywatch",
      "~/Library/Logs/activitywatch",
    ]
  end
  on_linux do
    url "https://github.com/ActivityWatch/activitywatch/releases/download/v#{version}/activitywatch-linux-x86_64.AppImage"

    depends_on arch: :x86_64

    app_image "activitywatch-linux-x86_64.AppImage", target: "ActivityWatch.AppImage"

    zap trash: [
      "~/.cache/activitywatch",
      "~/.config/activitywatch",
      "~/.local/share/activitywatch",
    ]
  end

  name "ActivityWatch"
  desc "Time tracker"
  homepage "https://activitywatch.net/"

  livecheck do
    url :url
    strategy :github_latest
  end

  conflicts_with cask: [
    "activitywatch@beta",
    "activitywatch@experimental",
  ]
end
