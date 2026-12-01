cask "agentsview" do
  arch arm: "aarch64", intel: on_system_conditional(macos: "x64", linux: "amd64")
  os macos: "darwin", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.49.0"
  sha256 arm:          "220454a572c3350b2c77baa47cd9111b92f2f5d44eaddeefe420cf2b44a769fd",
         intel:        "3270b24a9af62cd22a3a7d9fcc0ac6754af32cb26c7c638ea8072e63ba54f9d9",
         arm64_linux:  "951e68f01c13e4442e52967748754074b89ecca4e62ff58d9b1efb530bb955cb",
         x86_64_linux: "a2742748f649607bb6f5be4c1ae647629e8f9d489e15d489f696c41f35235af7"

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
