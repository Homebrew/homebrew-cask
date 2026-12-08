cask "sabaki" do
  arch arm: "arm64", intel: "x64"
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.60.3"
  sha256 arm:          "ab36bc11fd971bedb704f56d6880d29d91c6edd052c6b0e1f180df3e67788d98",
         intel:        "80a1c16c45f1ede28a30a846e001ed35657ed0be6f1aaaedf13060beb5d2d524",
         arm64_linux:  "584f92ba3304ba1a9af2a08f7ef3ccbbbc1b0417a5882a2684826ad4b0391a73",
         x86_64_linux: "73d4371ee31a7f98a311e69f859b9c926d3f5d993451a143f4b535030b86e7c2"

  on_macos do
    depends_on macos: :monterey

    app "Sabaki.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/de.yichuanshen.sabaki.sfl*",
      "~/Library/Application Support/Sabaki",
      "~/Library/Preferences/de.yichuanshen.sabaki.plist",
      "~/Library/Saved Application State/de.yichuanshen.sabaki.savedState",
    ]
  end
  on_linux do
    app_image "sabaki-v#{version}-linux-#{arch}.AppImage", target: "Sabaki.AppImage"

    zap trash: "~/.config/Sabaki"
  end

  url "https://github.com/SabakiHQ/Sabaki/releases/download/v#{version}/sabaki-v#{version}-#{os}-#{arch}.#{url_end}"
  name "Sabaki"
  desc "Go board and SGF editor"
  homepage "https://sabaki.yichuanshen.de/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
