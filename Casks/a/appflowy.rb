cask "appflowy" do
  os macos: "macos-universal.zip", linux: "linux-x86_64.AppImage"

  version "0.15.2"
  sha256 arm:          "50422f7be0a2062ac19cab423a48e1db6ee90117bd4679955e3212ca69e0c617",
         intel:        "50422f7be0a2062ac19cab423a48e1db6ee90117bd4679955e3212ca69e0c617",
         x86_64_linux: "0036180d6ac865d352287bbe9b2f106bbc8c3739fa1d7fda15b8a196c7ca9201"

  on_macos do
    depends_on macos: :monterey

    app "AppFlowy.app"

    zap trash: [
      "~/Library/Application Scripts/com.appflowy.macos",
      "~/Library/Application Support/com.appflowy.appflowy.flutter",
      "~/Library/Containers/com.appflowy.macos",
      "~/Library/Preferences/com.appflowy.appflowy.flutter.plist",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "AppFlowy-#{version}-linux-x86_64.AppImage", target: "AppFlowy.AppImage"

    zap trash: "~/.local/share/AppFlowy"
  end

  url "https://github.com/AppFlowy-IO/AppFlowy/releases/download/#{version}/AppFlowy-#{version}-#{os}"
  name "AppFlowy"
  desc "Open-source project and knowledge management tool"
  homepage "https://www.appflowy.io/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
