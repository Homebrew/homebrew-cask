cask "agentsview" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.51.0"
  sha256 arm:          "31c94225c45e8ea04064cd0077ce14c857fb00caed1f5fa023efdfb8c68eeef5",
         intel:        "b3d6950a4e4f638882d951f7c52a32f197f2d601d7e3e302bba624b4011b1fb6",
         arm64_linux:  "3378c67fd5f62686d643155ba22776244b2e11fd089321a6cc17b60fccaac624",
         x86_64_linux: "4b38d2e54b6d1b327f0f795eb1953a74d33369494ac02e3b188237ccc4f4f710"

  on_macos do
    app "AgentsView.app"
    binary "#{appdir}/AgentsView.app/Contents/MacOS/agentsview"

    zap trash: [
      "~/.agentsview",
      "~/Library/Caches/agentsview",
      "~/Library/Caches/io.agentsview.desktop",
      "~/Library/Logs/io.agentsview.desktop",
      "~/Library/WebKit/io.agentsview.desktop",
    ]
  end
  on_linux do
    app_image "AgentsView_#{version}_#{arch}.AppImage", target: "AgentsView.AppImage"

    zap trash: [
      "~/.agentsview",
      "~/.local/share/applications/agentsview-desktop-handler.desktop",
      "~/.local/share/io.agentsview.desktop",
    ]
  end

  url "https://github.com/kenn-io/agentsview/releases/download/v#{version}/AgentsView_#{version}_#{arch}.#{url_end}"
  name "AgentsView"
  desc "Browse, search and analyse your past AI coding sessions"
  homepage "https://www.agentsview.io/"

  # Not every release on GitHub provides assets for the app, so we have to find
  # the newest one with the files the cask uses.
  livecheck do
    url :url
    regex(%r{/AgentsView[._-]v?(\d+(?:\.\d+)+)[._-]#{arch}[._-]#{url_end}}i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.map do |asset|
          match = asset["browser_download_url"]&.match(regex)
          next unless match

          match[1]
        end
      end.flatten
    end
  end
end
