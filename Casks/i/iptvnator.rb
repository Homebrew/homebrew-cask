cask "iptvnator" do
  arch arm: "arm64", intel: on_system_conditional(macos: "x64", linux: "x86_64")
  os macos: "mac", linux: "linux"
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.26.0"
  sha256 arm:          "1f710667cc4c10245c4ac0a18da3aa0b811e195191460c3e851ccb5f54c94178",
         intel:        "90ce180c3b647e647537cd806021844be9f51687b7ac402878d4535c0a62a9a7",
         arm64_linux:  "5231d6fb34fe634595f1e98acfbd81a186fc941a20048f0fa017426700feb190",
         x86_64_linux: "2f145afb9fcb85dabc79d1c679504e7032c6095d12c79ac8be492ea7ea59268d"

  on_macos do
    depends_on macos: :monterey

    app "IPTVnator.app"

    zap trash: [
      "~/.iptvnator",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.fourgray.iptvnator.sfl*",
      "~/Library/Application Support/iptvnator",
      "~/Library/Preferences/com.electron.iptvnator.plist",
      "~/Library/Preferences/com.fourgray.iptvnator.plist",
      "~/Library/Saved Application State/com.electron.iptvnator.savedState",
    ]
  end
  on_linux do
    app_image "iptvnator-#{version}-linux-#{arch}.AppImage", target: "IPTVnator.AppImage"

    zap trash: "~/.config/iptvnator"
  end

  url "https://github.com/4gray/iptvnator/releases/download/v#{version}/iptvnator-#{version}-#{os}-#{arch}.#{url_end}"
  name "IPTVnator"
  desc "Open Source m3u, m3u8 player"
  homepage "https://github.com/4gray/iptvnator"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
end
