cask "emdash" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "1.2.19"
  sha256 arm:          "a6f5828383a135fd5198937ba4f8f7d802369efde9ad21d0d99dd37815680af7",
         intel:        "94e2f2526eca838c5162c093b1571f6180e98dff9418787be94fbb24bfd8bebb",
         arm64_linux:  "6a2849e7e6b54cb74fc3383cd60d7ab5870269a2088f672748bc648dc271933a",
         x86_64_linux: "603dbedba09a1e30a57e3bda85bc23282f0742fe62d71d6ce91ee8958656b83a"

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
