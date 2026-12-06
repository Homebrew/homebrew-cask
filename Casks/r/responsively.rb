cask "responsively" do
  arch arm: "-arm64"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "2.0.0"
  sha256 arm:          "1c8b3d6a423effbb2a2eb0e2a342da5bad9f309632df40c46e557c76933fab1e",
         intel:        "a8391bebede07f79f33529e3830ca847b5b6affcb6f15511ec889ce17a85601b",
         arm64_linux:  "3fdb6bd2cb0065ac330ad651bb97fd11e81b46c40386f3650aeedcf1f94c4210",
         x86_64_linux: "69a99499a3892f795c90ee1fb9e660f3d7c9c0381177c7cb612cf7e7ff6d156f"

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
