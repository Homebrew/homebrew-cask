cask "emdash" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "1.2.26"
  sha256 arm:          "3d9b195f35af2e10890dcee170fccd06f8fa369b99dacdeb45b12eee0a3375b4",
         intel:        "f00a8286b78d37698e5bd575b76a32eaf0666e3bdd60e4ae26a9f3580abc92f8",
         arm64_linux:  "576feb21556498519ca161e6abedffa6140a9d42e21494a28ee6ff737b1c7845",
         x86_64_linux: "46059da62ac837c048f186a1fb949af62e198e228fc0d7fd6eb29521aa819f8c"

  on_macos do
    depends_on macos: :ventura

    app "Emdash.app"

    uninstall quit: "com.emdash.stable"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.emdash.sfl*",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.emdash.stable.sfl*",
      "~/Library/Application Support/Emdash",
      "~/Library/Logs/emdash",
      "~/Library/Preferences/com.emdash.plist",
      "~/Library/Preferences/com.emdash.stable.plist",
      "~/Library/Saved Application State/com.emdash.savedState",
    ]
  end
  on_linux do
    app_image "emdash-#{arch}.AppImage", target: "Emdash.AppImage"

    zap trash: "~/.config/emdash"
  end

  url "https://github.com/generalaction/emdash/releases/download/v#{version}/emdash-#{arch}.#{os}"
  name "Emdash"
  desc "UI for running multiple coding agents in parallel"
  homepage "https://www.emdash.sh/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
