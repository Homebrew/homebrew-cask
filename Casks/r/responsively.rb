cask "responsively" do
  arch arm: "-arm64"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.0.1"
  sha256 arm:          "fb0740a127c1682f8b11d077dabf77dfe221490356a080583432f2fa880988f4",
         intel:        "29cf8baf446224154ecc6918273040901b74ccca963e56566b9843f9adeae4e9",
         arm64_linux:  "6c78bc9c9957964ecfa587a9fd8723f1fea44b2fcca7fa6e8a58f3710e84dfa8",
         x86_64_linux: "a47da83d0ec07ddbf49e12a9fd5c2cbb8b365ea6b00e272565f76f80e8151f50"

  on_macos do
    depends_on macos: :ventura

    app "ResponsivelyApp.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/app.responsively.sfl*",
      "~/Library/Application Support/ResponsivelyApp",
      "~/Library/Logs/ResponsivelyApp",
      "~/Library/Preferences/app.responsively.plist",
    ]
  end
  on_linux do
    app_image "ResponsivelyApp-#{version}#{arch}.AppImage", target: "ResponsivelyApp.AppImage"

    zap trash: "~/.config/ResponsivelyApp"
  end

  url "https://github.com/responsively-org/responsively-app-releases/releases/download/v#{version}/ResponsivelyApp-#{version}#{arch}.#{url_end}"
  name "Responsively"
  desc "Modified browser that helps in responsive web development"
  homepage "https://responsively.app/"

  auto_updates true
end
