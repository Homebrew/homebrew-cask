cask "aigcpanel" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.8.0"
  sha256 arm:          "409f5313a6547da69bdc1c04878aa8ac2022e272edab0ae524785e187ac45a6d",
         intel:        "c8f6490313df75c0c68a44c059f52497a885e6e7f040b59346678bd7ac1dcc5c",
         arm64_linux:  "a5d7e0224cf71ebdc235f9ad44f9fcd68dbaffcb56b6cf4f23fea73b998c779a",
         x86_64_linux: "1e2ff65adef57ccdedc1c38ec33163bbd43fd93ffa2e205e13b1397eb743615f"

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
