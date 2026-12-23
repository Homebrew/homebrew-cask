cask "koodo-reader" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "2.5.1"
  sha256 arm:          "885946e299b1e9052e8ab35ec733a3cec56c7accf3b904c406270c14ed55131d",
         intel:        "d9e2e68a9cfc505caefa1961db09c92be6a0a2949374c6e15784136eef0efd9b",
         arm64_linux:  "a35a35defda68da87966bdb223b39b4ed59e789b38db795d53af10430ae3fbf5",
         x86_64_linux: "09ddd026974076fb39818b3493db5441a2718b73ee15a9030a8bed6412f3a504"

  on_macos do
    disable! date: "2026-09-01", because: :fails_gatekeeper_check

    app "Koodo Reader.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/xyz.960960.koodo.sfl*",
      "~/Library/Application Support/koodo-reader",
      "~/Library/Preferences/xyz.960960.koodo.plist",
      "~/Library/Saved Application State/xyz.960960.koodo.savedState",
    ]
  end
  on_linux do
    app_image "Koodo-Reader-#{version}-#{arch}.AppImage", target: "Koodo Reader.AppImage"

    zap trash: "~/.config/koodo-reader"
  end

  url "https://github.com/koodo-reader/koodo-reader/releases/download/v#{version}/Koodo-Reader-#{version}-#{arch}.#{os}"
  name "Koodo Reader"
  desc "Open-source e-book reader"
  homepage "https://www.koodoreader.com/en"
end
