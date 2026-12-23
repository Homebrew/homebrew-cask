cask "polypane" do
  arch arm: "-arm64"
  file_ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "32.1.1"
  sha256 arm:          "747a64321220c9d284dda9027f1ea2c3ae2b82eedf3870d881234bf66656f29e",
         intel:        "4516bda7c15304b49557506eb48a172b5911159992a6f5ea8995b9a3a2ad36d1",
         arm64_linux:  "87d847dcff34cb6ce94b7340cfd2b90fb819fcf063233a4bfc584d3d37c178a9",
         x86_64_linux: "066481a2d6dd929a2cc63c2b61bf7f8ea629ea4e02c6d371191427cdb8689768"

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
