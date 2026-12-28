cask "keyguard" do
  arch arm:   on_system_conditional(macos: "apple", linux: "aarch64"),
       intel: on_system_conditional(macos: "intel", linux: "x86_64")
  os linux: "linux-"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "4.0.0,20261228"
  sha256 arm:          "b608015a1f438cd944715858e070760ad64868f5b7d2c8dabd166a21b0daae78",
         intel:        "0c8e6a68dde89e351299c1026b0387c522b12841accc501ba674f5ce3f042c30",
         arm64_linux:  "f6d8963ffefc932c2971699994c4faef6a2cfff024934ca01ce5235b7d563f41",
         x86_64_linux: "4d39b30c396332392ebd9b77105d6d520058aaba51ef5a5e4fb60386417790d6"

  on_macos do
    app "Keyguard.app"

    zap trash: [
      "~/.keyguard",
      "~/Library/Application Support/keyguard",
      "~/Library/Preferences/com.artemchep.keyguard.plist",
      "~/Library/Saved Application State/com.artemchep.keyguard.savedState",
    ]
  end
  on_linux do
    app_image "Keyguard-#{version.csv.first}-linux-#{arch}.AppImage", target: "Keyguard.AppImage"

    zap trash: [
      "~/.cache/keyguard",
      "~/.config/keyguard",
      "~/.local/share/keyguard",
    ]
  end

  url "https://github.com/AChep/keyguard-app/releases/download/r#{version.csv.second}/Keyguard-#{version.csv.first}-#{os}#{arch}.#{url_end}"
  name "Keyguard"
  desc "Client for the Bitwarden platform"
  homepage "https://github.com/AChep/keyguard-app"

  livecheck do
    url :url
    regex(%r{/r?(\d+(?:\.\d+)*)/Keyguard[._-](\d+(?:\.\d+)+)[._-]#{os}#{arch}\.#{url_end}$}i)
    strategy :github_latest do |json, regex|
      json["assets"]&.map do |asset|
        match = asset["browser_download_url"]&.match(regex)
        next if match.blank?

        "#{match[2]},#{match[1]}"
      end
    end
  end
end
