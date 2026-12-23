cask "headlamp" do
  arch arm: "arm64", intel: "x64"
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.47.0"
  sha256 arm:          "21c663601f237140225c98decf75000c65992eadc47466a17d95f7666122dded",
         intel:        "57361c44bd6365d982ffd39b693bb54298eaf3c0f8a7c43396a44e4fca56a6f6",
         arm64_linux:  "99e3490fb4fb4df2e57024b0a5248bdef4a0d33c3cbd4cf5e03b018e1a656edf",
         x86_64_linux: "f7ec4af28eba0646e07b63d20be2e2a4f178fdd621493afaf6e4c3e463af4eaf"

  on_macos do
    depends_on macos: :monterey

    app "Headlamp.app"

    uninstall quit: "com.kinvolk.headlamp"

    zap trash: [
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.microsoft.headlamp.sfl*",
      "~/Library/Application Support/Headlamp",
      "~/Library/Logs/Headlamp",
      "~/Library/Preferences/com.kinvolk.headlamp.plist",
      "~/Library/Preferences/com.microsoft.Headlamp.plist",
    ]
  end
  on_linux do
    app_image "Headlamp-#{version}-linux-#{arch}.AppImage", target: "Headlamp.AppImage"

    zap trash: "~/.config/Headlamp"
  end

  url "https://github.com/headlamp-k8s/headlamp/releases/download/v#{version}/Headlamp-#{version}-#{os}-#{arch}.#{url_end}"
  name "Headlamp"
  desc "UI for Kubernetes"
  homepage "https://headlamp.dev/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end
end
