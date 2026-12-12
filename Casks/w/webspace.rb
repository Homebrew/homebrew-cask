cask "webspace" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.1"
  sha256 arm:          "a7e5f0b8bcb0599ce36c3eaefa0ae9e0a248de1719c8a5a74532f895316079e3",
         intel:        "a7e5f0b8bcb0599ce36c3eaefa0ae9e0a248de1719c8a5a74532f895316079e3",
         arm64_linux:  "470afaa778ecae532bd8e31394e3fcabcb176966df233b28b252729ebb1f4c10",
         x86_64_linux: "2979c7f516f4cee15e069a621a80c672cd968705a1488c05dc7feaf0717c3b18"

  on_macos do
    url "https://github.com/theoden8/webspace_app/releases/download/v#{version}/webspace.dmg"

    app "Webspace.app"

    zap trash: [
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
