cask "zettlr" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "dmg", linux: "AppImage"

  version "4.11.1"
  sha256 arm:          "279f9f690f676e95a655078f549af779a6e1cf26a5deac0dbd944b9886990b48",
         intel:        "473de38b4ad90027a9c8b2f69e30cd8d6df3a1428e24d7a451e6e9ffab5f9fc9",
         arm64_linux:  "2313f1b09fdd401c1a1db1fda170a03c0dd7956501357adf2ad36d702d7143a0",
         x86_64_linux: "226a949f4451732c65bdc527aabed02bb5ba7c522dd921c119102d786dd7c4c6"

  on_macos do
    depends_on macos: :ventura

    app "Zettlr.app"

    uninstall quit: "com.zettlr.app"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.zettlr.app.sfl*",
      "~/Library/Application Support/zettlr",
      "~/Library/Logs/Zettlr",
      "~/Library/Preferences/com.zettlr.app.plist",
      "~/Library/Saved Application State/com.zettlr.app.savedState",
    ]
  end
  on_linux do
    app_image "Zettlr-#{version}-#{arch}.AppImage", target: "Zettlr.AppImage"

    zap trash: "~/.config/Zettlr"
  end

  url "https://github.com/Zettlr/Zettlr/releases/download/v#{version}/Zettlr-#{version}-#{arch}.#{os}"
  name "Zettlr"
  desc "Open-source markdown editor"
  homepage "https://www.zettlr.com/"
end
