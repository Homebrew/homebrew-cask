cask "another-redis-desktop-manager" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "1.7.6"
  sha256 arm:          "8300c994b183f300d922afed2b223d14af04240b627bd40672239968d0186a50",
         intel:        "ebec845bd1f19a9aad78705b351a51b27d7df9d76f612e94cbe112af945e2b5d",
         arm64_linux:  "fff359058f2a48959bde6c5c7cde6e58bee30c28b269861f0f307e570dffe782",
         x86_64_linux: "6ee51c3ed14bfacbb184373c61d3f6130088441426a1d0113a95afb8738e434f"

  on_macos do
    app "Another Redis Desktop Manager.app"

    zap trash: [
      "~/Library/Application Support/another-redis-desktop-manager",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/me.qii404.another-redis-desktop-manager.sfl*",
      "~/Library/Preferences/me.qii404.another-redis-desktop-manager.plist",
    ]
  end
  on_linux do
    app_image "Another-Redis-Desktop-Manager-linux-#{version}-#{arch}.AppImage",
              target: "AnotherRedisDesktopManager.AppImage"

    zap trash: "~/.config/another-redis-desktop-manager"
  end

  url "https://github.com/qishibo/AnotherRedisDesktopManager/releases/download/v#{version}/Another-Redis-Desktop-Manager-#{os}-#{version}-#{arch}.#{url_end}"
  name "Another Redis Desktop Manager"
  desc "Redis desktop manager"
  homepage "https://github.com/qishibo/AnotherRedisDesktopManager/"

  livecheck do
    url :url
    strategy :github_latest
  end
end
