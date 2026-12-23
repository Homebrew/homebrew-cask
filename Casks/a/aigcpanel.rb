cask "aigcpanel" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.9.0"
  sha256 arm:          "064ade47e276b39b2377deb86de946aa09195a694c954c520067b3a05adc730e",
         intel:        "9919ded2418d70de8c978227af6d92ef96bef63c187dc6849205419bc0165822",
         arm64_linux:  "68d5a724980c805c0170d239b570f43de0211ac77cb9f5e2ec59762aba30bff5",
         x86_64_linux: "512d30874cd52022dc98e06216b9a891fdd0a42ff1c0445f7483a776784ac319"

  release_version = version.csv.second || version.csv.first
  on_macos do
    depends_on macos: :ventura

    app "AigcPanel.app"

    uninstall quit: "AigcPanel"

    zap trash: [
      "~/Library/Application Support/aigcpanel",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/aigcpanel.sfl*",
      "~/Library/Preferences/AigcPanel.plist",
      "~/Library/Saved Application State/AigcPanel.savedState",
    ]
  end
  on_linux do
    app_image "AigcPanel-#{release_version}-linux-#{arch}.AppImage",
              target: "AigcPanel.AppImage"

    zap trash: "~/.config/aigcpanel"
  end

  url "https://github.com/modstart-lib/aigcpanel/releases/download/v#{version.csv.first}/AigcPanel-#{release_version}-#{os}-#{arch}.#{url_end}"
  name "AigcPanel"
  desc "AI video, audio and broadcast generator"
  homepage "https://aigcpanel.com/"

  livecheck do
    url :url
    regex(%r{/v?(\d+(?:\.\d+)+)/AigcPanel[._-]v?(\d+(?:\.\d+)+)[._-]#{os}[._-]#{arch}\.#{url_end}}i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.map do |asset|
          match = asset["browser_download_url"]&.match(regex)
          next if match.blank?

          match.values_at(1, 2).uniq.join(",")
        end
      end.flatten
    end
  end
end
