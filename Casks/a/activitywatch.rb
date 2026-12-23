cask "activitywatch" do
  arch arm: "arm64", intel: "x86_64"

  version "0.14.5"
  sha256 arm:          "d11a43a15d7ccedaef16a62c2888ccdf66637ee3e9eeadb700833365f291ac79",
         intel:        "e58cdadd4a194c89392d9ba994e1dd998f5b81df5ea2c0fea1c48b718c344676",
         x86_64_linux: "c7cea078e2d97f89fd6c5f8472019e53ebd15109cff71ab1fc315350e76605af"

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
