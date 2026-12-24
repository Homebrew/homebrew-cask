cask "polypane" do
  arch arm: "-arm64"
  file_ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "32.1.2"
  sha256 arm:          "11b0840c62621a5eba07430b206aca759c08f22af5176c07b649d9e62f1bcc8c",
         intel:        "2b49fbe155053182d226789f2d8becc10fc1e619f3ead0ee2a704a237aa92c7d",
         arm64_linux:  "51a6b7ffd1830fb593c2b111a9499e1a173f632742db14450d6d1362ec536065",
         x86_64_linux: "655eeefa92197b482456527c44feecef068fd28fc0a86ddbf5d09c1475ee1179"

  on_macos do
    depends_on macos: :ventura

    app "Polypane.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.firstversionist.polypane.sfl*",
      "~/Library/Application Support/Polypane",
      "~/Library/Caches/com.firstversionist.polypane",
      "~/Library/Caches/com.firstversionist.polypane.ShipIt",
      "~/Library/Logs/Polypane",
      "~/Library/Preferences/com.firstversionist.polypane.plist",
      "~/Library/Saved Application State/com.firstversionist.polypane.savedState",
    ]
  end
  on_linux do
    app_image "Polypane-#{version}#{arch}.AppImage", target: "Polypane.AppImage"

    zap trash: "~/.config/Polypane"
  end

  url "https://github.com/firstversionist/polypane/releases/download/v#{version}/Polypane-#{version}#{arch}.#{file_ext}"
  name "Polypane"
  desc "Browser for ambitious developers"
  homepage "https://polypane.app/"
end
