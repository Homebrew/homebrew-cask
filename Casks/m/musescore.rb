cask "musescore" do
  arch arm: "aarch64", intel: "x86_64"
  os macos: ".dmg", linux: "-#{arch}.AppImage"

  version "4.7.8.261202124,4.7.8"
  sha256 arm:          "9d6f24d9cdf7293a1c6e9c5486e8f281ea18c91bf6794c48bc20ded255e63207",
         intel:        "9d6f24d9cdf7293a1c6e9c5486e8f281ea18c91bf6794c48bc20ded255e63207",
         arm64_linux:  "384b02f16147eb1dcdf7f75fd41f6dbee8faaa1cd7aa0d2b9e396e1b6b204eba",
         x86_64_linux: "afd44bd4917225b6ec6e7030ed2e9085250ac5f33e5ff617d7f9cdab7b4d5979"

  on_macos do
    app "MuseScore #{version.major}.app"
    command_wrapper "mscore",
                    executable: "#{appdir}/MuseScore #{version.major}.app/Contents/MacOS/mscore"

    uninstall quit: "org.musescore.MuseScore"

    zap trash: [
      "~/Library/Application Support/MuseScore",
      "~/Library/Caches/MuseScore",
      "~/Library/Caches/org.musescore.MuseScore",
      "~/Library/Preferences/org.musescore.MuseScore*.plist",
      "~/Library/Saved Application State/org.musescore.MuseScore.savedState",
    ]
  end
  on_linux do
    app_image "MuseScore-Studio-#{version.csv.first}-#{arch}.AppImage", target: "MuseScore.AppImage"

    zap trash: [
      "~/.cache/MuseScore",
      "~/.config/MuseScore",
      "~/.local/share/MuseScore",
    ]
  end

  url "https://github.com/musescore/MuseScore/releases/download/v#{version.csv.second}/MuseScore-Studio-#{version.csv.first}#{os}"
  name "MuseScore"
  desc "Open-source music notation software"
  homepage "https://musescore.org/"

  livecheck do
    url :url
    regex(%r{/v?(\d+(?:\.\d+)+)/MuseScore[._-]Studio[._-]v?(\d+(?:\.\d+)+)\.dmg}i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["browser_download_url"]&.match(regex)
        next if match.blank?

        "#{match[2]},#{match[1]}"
      end
    end
  end

  auto_updates true
end
