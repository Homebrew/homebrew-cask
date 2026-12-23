cask "webspace" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.2"
  sha256 arm:          "db5ef11c3be582e56c2b870199083292fd16cd596930c46b490907e074cc1943",
         intel:        "db5ef11c3be582e56c2b870199083292fd16cd596930c46b490907e074cc1943",
         arm64_linux:  "c8bb30529bf5aa4ef51a4b944b35473878cca0352dc0f303caf66175cd63e877",
         x86_64_linux: "8855972feebdc65e8300950647f18f2d804ca3cbfdf4fca05914bf1a981252c4"

  on_macos do
    url "https://github.com/theoden8/webspace_app/releases/download/v#{version}/webspace.dmg"

    depends_on macos: :monterey

    app "Webspace.app"

    zap trash: [
      "~/Library/Application Scripts/7NGC2P87LM.group.org.codeberg.theoden8.webspace",
      "~/Library/Application Scripts/org.codeberg.theoden8.webspace*",
      "~/Library/Containers/org.codeberg.theoden8.webspace*",
      "~/Library/Group Containers/7NGC2P87LM.group.org.codeberg.theoden8.webspace",
    ]
  end
  on_linux do
    url "https://github.com/theoden8/webspace_app/releases/download/v#{version}/WebSpace-#{version}-#{arch}.AppImage"

    app_image "WebSpace-#{version}-#{arch}.AppImage", target: "Webspace.AppImage"

    zap trash: [
      "#{ENV.fetch("HOMEBREW_XDG_CACHE_HOME", "~/.cache")}/flutter_inappwebview/containers/ws-*",
      "#{ENV.fetch("HOMEBREW_XDG_CACHE_HOME", "~/.cache")}/flutter_inappwebview/org.codeberg.theoden8.webspace",
      "#{ENV.fetch("HOMEBREW_XDG_CACHE_HOME", "~/.cache")}/org.codeberg.theoden8.webspace",
      "#{ENV.fetch("HOMEBREW_XDG_DATA_HOME", "~/.local/share")}/flutter_inappwebview/containers/ws-*",
      "#{ENV.fetch("HOMEBREW_XDG_DATA_HOME", "~/.local/share")}/flutter_inappwebview/org.codeberg.theoden8.webspace",
      "#{ENV.fetch("HOMEBREW_XDG_DATA_HOME", "~/.local/share")}/org.codeberg.theoden8.webspace",
    ]
  end

  name "Webspace"
  desc "Site-specific browser for web apps"
  homepage "https://github.com/theoden8/webspace_app"
end
