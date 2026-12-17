cask "activitywatch" do
  arch arm: "arm64", intel: "x86_64"

  version "0.14.4"
  sha256 arm:          "a155559a68db6d696f3f0c0969802d276713413959d445985e383ffabe923f4e",
         intel:        "45864bb326398e1f8c544c9279c48c2923927458cf3b196cadc06c31b0588980",
         x86_64_linux: "357118c0f594c5e5ee8ebe5c35b4a60e808ea095a4685510ca80c2d4640aecc1"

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
