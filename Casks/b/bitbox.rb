cask "bitbox" do
  url_end = on_system_conditional macos: "macOS.dmg", linux: "x86_64.AppImage"

  version "4.53.2"
  sha256 arm:          "356fe145aa9aadd4d7c20aad7a3c92448f45dbe9f31288cdd3afd09ac68249b6",
         intel:        "356fe145aa9aadd4d7c20aad7a3c92448f45dbe9f31288cdd3afd09ac68249b6",
         x86_64_linux: "c27c6ac9255ee519c84f130aa988b759a815e9e93c0b9ed94e59d599ea4e8d86"

  on_macos do
    depends_on macos: :monterey

    app "BitBox.app"

    zap trash: [
      "~/Library/Application Support/bitbox",
      "~/Library/Preferences/ch.shiftcrypto.BitBoxApp.plist",
      "~/Library/Preferences/ch.shiftcrypto.wallet.plist",
      "~/Library/Saved Application State/ch.shiftcrypto.wallet.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "BitBox-#{version}-x86_64.AppImage", target: "BitBox.AppImage"

    zap trash: [
          "~/.cache/Shift Crypto/BitBoxApp",
          "~/.config/bitbox",
          "~/.local/share/Shift Crypto/BitBoxApp",
        ],
        rmdir: [
          "~/.cache/Shift Crypto",
          "~/.local/share/Shift Crypto",
        ]
  end

  url "https://github.com/BitBoxSwiss/bitbox-wallet-app/releases/download/v#{version}/BitBox-#{version}-#{url_end}"
  name "BitBox"
  desc "Protect your coins with the latest Swiss made hardware wallet"
  homepage "https://bitbox.swiss/"

  # Not every GitHub release provides a file for macOS, so we check multiple
  # recent releases instead of only the "latest" release.
  # https://bitbox.swiss/download/ blocks GitHub's runners, so it can't be used.
  livecheck do
    url :url
    regex(/^BitBox[._-]v?(\d+(?:\.\d+)+)[._-]#{url_end}$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        release["assets"]&.map do |asset|
          match = asset["name"]&.match(regex)
          next if match.blank?

          match[1]
        end
      end.flatten
    end
  end
end
