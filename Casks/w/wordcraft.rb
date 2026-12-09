cask "wordcraft" do
  arch arm:   on_system_conditional(macos: "universal", linux: "aarch64"),
       intel: on_system_conditional(macos: "universal", linux: "x86_64")
  os macos: "macos", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.21.0"
  sha256 arm:          "e08639baa1e45eed3341e4a91bab37e76b5cfbc259dd856bf2881a0264823cfa",
         intel:        "e08639baa1e45eed3341e4a91bab37e76b5cfbc259dd856bf2881a0264823cfa",
         arm64_linux:  "d8df0903a28a71ac8260f712908998e56fa4bd04879fdb6e0ab09e63e6ddea80",
         x86_64_linux: "caeeab2eb38eb289b556670c565f792bad98ffe587dba045f7a7c281e107f863"

  on_macos do
    app "WordCraft.app"

    zap trash: "~/Library/Application Support/WordCraft"
  end
  on_linux do
    app_image "wordcraft-#{version}-linux-#{arch}.AppImage", target: "WordCraft.AppImage"

    zap trash: "~/.config/wordcraft"
  end

  url "https://github.com/storytold/wordcraft/releases/download/v#{version}/wordcraft-#{version}-#{os}-#{arch}.#{url_end}"
  name "WordCraft"
  desc "Word processor"
  homepage "https://github.com/storytold/wordcraft"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
