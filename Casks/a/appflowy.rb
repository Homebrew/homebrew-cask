cask "appflowy" do
  os macos: "macos-universal.zip", linux: "linux-x86_64.AppImage"

  version "0.15.3"
  sha256 arm:          "e32e9feba36996154f5fe257b7b699e32636a0a914d872a95ae5c7f3c8e8a439",
         intel:        "e32e9feba36996154f5fe257b7b699e32636a0a914d872a95ae5c7f3c8e8a439",
         x86_64_linux: "ac0124c4ea59544bd292d1ec2ad306506d9ca40b2bfc72d63e7b570cce615e1f"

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
