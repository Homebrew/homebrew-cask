cask "keyguard" do
  arch arm:   on_system_conditional(macos: "apple", linux: "aarch64"),
       intel: on_system_conditional(macos: "intel", linux: "x86_64")
  os linux: "linux-"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "3.14.0,20261212"
  sha256 arm:          "930837de0ca7a2ea2d2c31eaf3c640cb72c8b3a04da90606a5b9f94493b2bebe",
         intel:        "0cc78411a0cf0762acc5cb778ad4194bd567446405324e63d935097a2d4e6543",
         arm64_linux:  "55e8dd8c77e05930a75605e75b4c25496ed3a5f8452fe5622110e853998a6c21",
         x86_64_linux: "c974b37c6bbbf44a6ce1c80a8b4534493141b58abd94e138d2d7b1d74df4f86a"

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
