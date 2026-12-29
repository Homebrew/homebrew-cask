cask "cloudpouch" do
  url_end = on_system_conditional macos: "-universal-mac.zip", linux: ".AppImage"

  version "2.2.0"
  sha256 arm:          "0974ff3d2ba92799a3bec655cf734f383ee3a4757200c221d66ff79a352cd62f",
         intel:        "0974ff3d2ba92799a3bec655cf734f383ee3a4757200c221d66ff79a352cd62f",
         x86_64_linux: "6350dd882148e4feb6124b14f9b7c012bc5fc1bf9ad51bb15ac8e100c618f2c1"

  on_macos do
    depends_on macos: :monterey

    app "CloudPouch.app"

    zap trash: [
      "~/.cloudpouch-aws-sso-client-credentials",
      "~/Library/Application Support/CloudPouch",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.cloudpouch.cloudpouch.sfl*",
      "~/Library/Logs/CloudPouch",
      "~/Library/Preferences/dev.cloudpouch.cloudpouch.plist",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "CloudPouch-#{version}.AppImage", target: "CloudPouch.AppImage"

    zap trash: [
      "~/.cache/cloudpouch-updater",
      "~/.cloudpouch-aws-sso-client-credentials",
      "~/.config/CloudPouch",
    ]
  end

  url "https://github.com/CloudPouch/CloudPouch.dev/releases/download/v#{version}/CloudPouch-#{version}#{url_end}"
  name "CloudPouch"
  desc "AWS cloud FinOps tool"
  homepage "https://cloudpouch.dev/"

  auto_updates true
end
