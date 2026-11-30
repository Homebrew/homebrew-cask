cask "uniclipboard" do
  version "2.0.0,21"

  on_arm do
    sha256 "4f9b7dbf206733e54e1207800afaff05fd97afbe4561d225aad92caeef778c6f"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.0.0-build.21/uniclipboard-2.0.0-build.21-darwin-arm64.dmg", verified: "github.com/UniClipboard/UniClipboard/"
  end
  on_intel do
    sha256 "9b0b8570f744e9030fe416570a332b58af38f4dea5597b087702673eda35bbe1"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.0.0-build.21/uniclipboard-2.0.0-build.21-darwin-amd64.dmg", verified: "github.com/UniClipboard/UniClipboard/"
  end

  name "Unic"
  desc "Cross-device clipboard synchronization"
  homepage "https://uniclipboard.app/"

  livecheck do
    url "https://github.com/UniClipboard/UniClipboard"
    regex(%r{^desktop/v(\d+(?:\.\d+)+)-build\.(\d+)$}i)
    strategy :github_latest do |json, regex|
      match = json["tag_name"]&.match(regex)
      "#{match[1]},#{match[2]}" if match
    end
  end

  depends_on macos: ">= :ventura"

  app "UniClipboard.app"

  zap trash: [
    "~/Library/Application Support/app.uniclipboard.desktop",
    "~/Library/Application Support/app.uniclipboard.desktop-upgrade-backups",
    "~/Library/Caches/app.uniclipboard.desktop",
    "~/Library/Logs/app.uniclipboard.desktop",
    "~/Library/Preferences/app.uniclipboard.desktop.plist",
    "~/Library/WebKit/app.uniclipboard.desktop",
    "~/Library/WebKit/app.uniclipboard.desktop.ui",
  ]
end
