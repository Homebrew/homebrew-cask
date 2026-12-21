cask "polypane" do
  arch arm: "-arm64"
  file_ext = on_system_conditional macos: "dmg", linux: "AppImage"

  version "32.1.0"
  sha256 arm:          "293415e071f16a35c40aa6814960deededab5ef649d014d183e56eca90c45dbf",
         intel:        "2ccdd40aa2e156722584ee8a62beab39243b26de5cbf75d4b6a57e7b93fb003d",
         arm64_linux:  "73d7a87a60d81b2e017a2930e81386841c8b8b05f88f680f45edecaa9f60a592",
         x86_64_linux: "6065d0da52bfde341767e0528a1226d6d3d35b44541199659a8cfd5a3126f816"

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
