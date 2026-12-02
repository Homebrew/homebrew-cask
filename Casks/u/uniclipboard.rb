cask "uniclipboard" do
  version "2.1.0,9"

  on_arm do
    sha256 "c89fdb9eca73a470c6b5b1fc1973f114a4e51f2090f33d2342551dc3b25ef11f"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.1.0-build.9/uniclipboard-2.1.0-build.9-darwin-arm64.dmg", verified: "github.com/UniClipboard/UniClipboard/"
  end
  on_intel do
    sha256 "6e978cbb1a188a819d258817ef7afc45e38d772509fd2bc09e552d0507cc16f6"

    url "https://github.com/UniClipboard/UniClipboard/releases/download/desktop%2Fv2.1.0-build.9/uniclipboard-2.1.0-build.9-darwin-amd64.dmg", verified: "github.com/UniClipboard/UniClipboard/"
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
