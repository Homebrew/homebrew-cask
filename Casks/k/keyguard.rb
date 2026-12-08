cask "keyguard" do
  arch arm:   on_system_conditional(macos: "apple", linux: "aarch64"),
       intel: on_system_conditional(macos: "intel", linux: "x86_64")
  os linux: "linux-"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "3.13.0,20261208"
  sha256 arm:          "97443d2ca197f2fe99d9e074697a88f8ee6416e3c3065e49dab01f926676981e",
         intel:        "58b72a185607d1a5ff9d03fd008bc444cc0f4e641a9d2b83a430417f8922f856",
         arm64_linux:  "232eca6c89e536e8b1a3649f2a035274d2b456a6541842c691d16beba8e6ff8b",
         x86_64_linux: "9f38421dc1b641ed3f8471ddaf58cf175790c7a57ffded04a7d3d38979427150"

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
