cask "appflowy" do
  os macos: "macos-universal.zip", linux: "linux-x86_64.AppImage"

  version "0.16.0"
  sha256 arm:          "6625ae8094f6c9bf63c2022de6005a8f89b890db868af806e28199e7b383c8d7",
         intel:        "6625ae8094f6c9bf63c2022de6005a8f89b890db868af806e28199e7b383c8d7",
         x86_64_linux: "ba020332c4848212ba9295a89fe53af1343f1fd9d6d0040b7792878ecbe8eb16"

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
