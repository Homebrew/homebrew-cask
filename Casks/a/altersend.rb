cask "altersend" do
  os macos: "dmg", linux: "AppImage"

  version "2.2.0"
  sha256 arm:          "ef0eaa30396f2705e82addd2d4af063c539996dae58dec9ae1afbac1e86babaf",
         intel:        "7bc4b7987d8f62a48cee4abfaf94932b038769d0a9b151ee84ee0c0bc65cd0f0",
         arm64_linux:  "f6de4d49071c69ffe13b0a6cbf605b0acf9b56615351309529b6f43e9d9aaf2a",
         x86_64_linux: "5aa08f8dff5ae872e89de91fdd6e71b7ee75bb3b3835368b5262eaa3dfd50d21"

  on_macos do
    arch arm: "-arm64"

    url "https://github.com/denislupookov/altersend/releases/download/v#{version}/AlterSend-#{version}#{arch}.#{os}"

    depends_on macos: :monterey

    app "AlterSend.app"

    zap trash: [
      "~/Library/Application Scripts/com.altersend.desktop.ShareExtension",
      "~/Library/Application Support/AlterSend",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.altersend.desktop.sfl*",
      "~/Library/Containers/com.altersend.desktop.ShareExtension",
      "~/Library/Preferences/com.altersend.desktop.plist",
    ]
  end
  on_linux do
    arch arm: "arm64", intel: "x86_64"

    url "https://github.com/denislupookov/altersend/releases/download/v#{version}/AlterSend-#{arch}.#{os}"

    app_image "AlterSend-#{arch}.AppImage", target: "AlterSend.AppImage"

    zap trash: "~/.config/AlterSend"
  end

  name "AlterSend"
  desc "Secure, peer-to-peer file transfer app"
  homepage "https://altersend.com/"
end
