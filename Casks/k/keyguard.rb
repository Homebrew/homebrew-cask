cask "keyguard" do
  arch arm:   on_system_conditional(macos: "apple", linux: "aarch64"),
       intel: on_system_conditional(macos: "intel", linux: "x86_64")
  os linux: "linux-"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "3.12.0,20261204"
  sha256 arm:          "a60aa191281d1309b480f37d91bf34e2e5bf60f20aae76d827e21b836a180fb9",
         intel:        "49d404ff30f0ed32615d193aebfda9237ea0c3009c3a7ce46f3f724bb63c91a7",
         arm64_linux:  "f97ad6df4a50e94d70eeb4e8a5f3f41b08bb03e730c78f68abe93c532b7e8a39",
         x86_64_linux: "19b4014b818cb9857ff57f77451ab478bc79176402d3b5f36eba5496fadd68aa"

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
