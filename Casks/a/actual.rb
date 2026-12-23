cask "actual" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "26.12.0"
  sha256 arm:          "50cf44e1c2dfbf2b09e19c4f8ea5a863424932ade77f5a67969822b0f4838acd",
         intel:        "29137add018d6abbf89eab451fb26c5d7eae4badc3abf957df6c8534e523b1e8",
         arm64_linux:  "4691ccfec0eab14119cee9a85c66c0f820cf648a16a700d97f7ba44ca1fd2eb9",
         x86_64_linux: "9bac3da9ab2f921a9255cfab1ac310fb6b30c3a88648f33e5cdd4a29b0788dfd"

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
