cask "raindropio" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "5.8.7"
  sha256 arm:          "3cdd90a0373d1b9ca2adb9af7105f7084dc045f9e41122f1f95cca1d91208cd6",
         intel:        "809f6dc8e47b89c2a38c008e51b95263c54759f94fc2148c93f03c2376fa1e2c",
         arm64_linux:  "8ced51b3a910d63c1cf8d2c39e8fe34da8f3f10baa4b285d139d8b4383e075a2",
         x86_64_linux: "f64eb5021f9cd9c889e5c2c254d00dd443e8270d418a684aaad78f683cdb9182"

  on_macos do
    depends_on macos: :monterey

    app "Raindrop.io.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/io.raindrop.macapp.sfl*",
      "~/Library/Application Support/Raindrop.io",
      "~/Library/Caches/com.apple.Safari/Extensions/Raindrop.io.safariextension",
      "~/Library/Cookies/io.raindrop.mac.binarycookies",
      "~/Library/HTTPStorages/io.raindrop.macapp",
      "~/Library/Preferences/io.raindrop.mac.helper.plist",
      "~/Library/Preferences/io.raindrop.mac.plist",
      "~/Library/Preferences/io.raindrop.macapp.plist",
      "~/Library/Safari/Extensions/Raindrop.io.safariextz",
      "~/Library/Saved Application State/io.raindrop.mac.savedState",
    ]
  end
  on_linux do
    app_image "Raindrop-#{arch}.AppImage", target: "Raindrop.io.AppImage"

    zap trash: "~/.config/Raindrop.io"
  end

  url "https://github.com/raindropio/desktop/releases/download/v#{version}/Raindrop-#{arch}.#{os}"
  name "Raindrop.io"
  desc "All-in-one bookmark manager"
  homepage "https://raindrop.io/"

  # First-party download page links to dmg file from GitHub "latest" release.
  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
