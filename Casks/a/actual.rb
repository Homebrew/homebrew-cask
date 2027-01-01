cask "actual" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "27.1.0"
  sha256 arm:          "dec43697387a2941c9d28fa01fc76132afcbbf83bc208611297bc877966940c4",
         intel:        "002d5ebe1d7c2a5f3e52bfc41b1f9074a5dc5098e3b1bdc94f0cbd834c949da9",
         arm64_linux:  "95bad07fde36323dbf869f26d4bd7999d24bc88f09e4fad731545196f196057f",
         x86_64_linux: "0c614779ce707af9103d7de8bc0eee80082bf58b27aab57ac23ea2d90cc206cd"

  on_macos do
    depends_on macos: :monterey

    app "Actual.app"

    zap trash: [
      "~/Documents/Actual",
      "~/Library/Application Support/Actual",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.actualbudget.actual.sfl*",
      "~/Library/Logs/Actual",
      "~/Library/Preferences/com.actualbudget.actual.plist",
      "~/Library/Saved Application State/com.actualbudget.actual.savedState",
    ]
  end
  on_linux do
    app_image "Actual-linux-#{arch}.AppImage", target: "Actual.AppImage"

    zap trash: "~/.config/Actual",
        rmdir: "~/Documents/Actual"
  end

  url "https://github.com/actualbudget/actual/releases/download/v#{version}/Actual-#{os}-#{arch}.#{url_end}"
  name "Actual"
  desc "Privacy-focused app for managing your finances"
  homepage "https://actualbudget.org/"
end
