cask "cloudpouch" do
  url_end = on_system_conditional macos: "-universal-mac.zip", linux: ".AppImage"

  version "2.1.1"
  sha256 arm:          "996f871a9da18a9a88ac828935a32cdae550c145eb02483ed14f01a563fc792d",
         intel:        "996f871a9da18a9a88ac828935a32cdae550c145eb02483ed14f01a563fc792d",
         x86_64_linux: "057bbc4a2286c13ac0b2cac40575dd6e382fd00ba132d8053f442a481f70ea93"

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
