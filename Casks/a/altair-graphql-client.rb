cask "altair-graphql-client" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "8.5.13"
  sha256 arm:          "ac117be59c608feba14171beb8890d38678aa58536a3c32d2ee81c4c75fedf54",
         intel:        "229460e941356eb6feeb6f83cf0c743ef250e67443bea511f34c668719e461a6",
         arm64_linux:  "2e6a00d6fce217f8fd7f1dddd6bcf8206da713751582ae712f250051c2004848",
         x86_64_linux: "11e9fa33e0cffdd84abb1c6b65db738783a8294ee8afd08377f78963e5480d56"

  on_macos do
    depends_on macos: :monterey

    app "Altair GraphQL Client.app"

    zap trash: [
      "~/Library/Application Support/Altair GraphQL Client",
      "~/Library/Application Support/altair",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.xkoji.altair.sfl*",
      "~/Library/Logs/Altair GraphQL Client",
      "~/Library/Preferences/com.electron.altair.helper.plist",
      "~/Library/Preferences/com.electron.altair.plist",
      "~/Library/Preferences/com.xkoji.altair.plist",
      "~/Library/Saved Application State/com.electron.altair.savedState",
    ]
  end
  on_linux do
    app_image "altair_#{version}_#{arch}_linux.AppImage", target: "Altair.AppImage"

    zap trash: "~/.config/Altair GraphQL Client"
  end

  url "https://github.com/imolorhe/altair/releases/download/v#{version}/altair_#{version}_#{arch}_#{os}.#{url_end}"
  name "Altair GraphQL Client"
  desc "GraphQL client"
  homepage "https://altairgraphql.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
