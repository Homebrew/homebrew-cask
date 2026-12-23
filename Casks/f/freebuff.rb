cask "freebuff" do
  version "0.0.212"
  sha256 "58cab353b2dd8cdbd4d4c2fa55339e307c9008807d5a72d257014b84cd6eb6dd"

  url "https://github.com/CodebuffAI/codebuff-community/releases/download/freebuff-desktop-v#{version}/Freebuff-#{version}-mac-arm64.dmg"
  name "Freebuff"
  desc "AI coding assistant"
  homepage "https://freebuff.com/"

  # Upstream marks every desktop release as a pre-release on GitHub, so we
  # check the update feed used by the app instead.
  livecheck do
    url "https://freebuff.com/api/desktop/updates/mac-arm64/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Freebuff.app"

  zap trash: [
        "~/.config/freebuff-desktop/projects",
        "~/.config/freebuff-desktop/runtimes",
        "~/.config/freebuff-desktop/state.json*",
        "~/.freebuff/toolchains",
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.freebuff.desktop.sfl*",
        "~/Library/Application Support/Freebuff",
        "~/Library/Caches/@codebufffreebuff-desktop-updater",
        "~/Library/Caches/com.freebuff.desktop.ShipIt",
        "~/Library/Logs/Freebuff",
        "~/Library/Preferences/com.freebuff.desktop.plist",
      ],
      rmdir: [
        "~/.config/freebuff-desktop",
        "~/.freebuff",
      ]
end
