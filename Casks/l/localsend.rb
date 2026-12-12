cask "localsend" do
  os macos: ".dmg", linux: "-linux-x86-64.AppImage"

  version "1.19.1"
  sha256 arm:          "92e70bef9a521623de8e2575fe2f2092e72e72fa7c5482b8b4db3ce6a6649b8c",
         intel:        "92e70bef9a521623de8e2575fe2f2092e72e72fa7c5482b8b4db3ce6a6649b8c",
         x86_64_linux: "4759ffbe0e6bfe126ff27025b151a803333ed05afe97a9407b5457812a6800ff"

  on_macos do
    app "LocalSend.app"

    zap trash: [
      "~/Library/Application Scripts/--AppIdentifierPrefix-localsend.shared_group",
      "~/Library/Application Scripts/org.localsend.localsendApp",
      "~/Library/Application Scripts/org.localsend.localsendApp.ShareExtension",
      "~/Library/Containers/org.localsend.localsendApp",
      "~/Library/Containers/org.localsend.localsendApp.ShareExtension",
      "~/Library/Group Containers/--AppIdentifierPrefix-localsend.shared_group",
      "~/Library/Preferences/org.localsend.localsendApp.plist",
      "~/Library/Saved Application State/org.localsend.localsendApp.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "LocalSend-#{version}-linux-x86-64.AppImage", target: "LocalSend.AppImage"

    zap trash: "~/.local/share/org.localsend.localsend_app"
  end

  url "https://github.com/localsend/localsend/releases/download/v#{version}/LocalSend-#{version}#{os}"
  name "LocalSend"
  desc "Open-source cross-platform alternative to AirDrop"
  homepage "https://localsend.org/"
end
