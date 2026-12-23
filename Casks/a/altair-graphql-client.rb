cask "altair-graphql-client" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "8.5.15"
  sha256 arm:          "36d1cd353d42377cb02fbc20da02b23815320f8db3a93760a22cd5a7036f2c91",
         intel:        "e685204c835a19c7ceacb847128515629afcd89dcc2590ed3baacc40cedef686",
         arm64_linux:  "990df6eac6e2d4b57558d18416ad9d0d25b629621f24546392f9c35d204e42d5",
         x86_64_linux: "e5ecde9cca438db414160d2cc960762997893eef30c48f9b5857f5d1da7793f6"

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
