cask "koodo-reader" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "2.5.2"
  sha256 arm:          "d23fb78de482e1beb41d77e2ca75a87388e71ae73eea335a835e4c83449847fe",
         intel:        "5df67ef2e2a1ed4beb1c000b6d062c466fb9f4511ad6230832bc4278eed6732e",
         arm64_linux:  "eec40996ba1bb0dba62caabeb05a2127af03328415cd891ed8d11b8ee7afb88c",
         x86_64_linux: "7518670b5f6db4680f26b3e6ff229f36644c2b0159748a898c338aefc4396896"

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
