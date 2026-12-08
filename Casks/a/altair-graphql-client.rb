cask "altair-graphql-client" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "zip", linux: "AppImage"

  version "8.5.12"
  sha256 arm:          "505d135ece5145204edf0bfa972ae22ea96e28d4551d02bbc42d8c0212876c07",
         intel:        "8800f5ad5d2e90eb197764b5d9ac34c380a86fffcf0127113a7238b33206ccf5",
         arm64_linux:  "4adc511fe061171640b996eba5e6a5ce38f76750e410b8826b0316fd9b2f82d7",
         x86_64_linux: "da1d3efcb2822ca0e7772387eb6155265378114604d7bfedb97eb502d950e5c5"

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
