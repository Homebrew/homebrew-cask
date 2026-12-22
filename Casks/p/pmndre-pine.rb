cask "pmndre-pine" do
  arch arm: "arm64", intel: "x64"

  version "0.100.0"
  sha256 arm:   "05a1b3162d0de634bc82794921a8920f1e1454417965e3be1621a45b39e84e81",
         intel: "12398ac7bf1fbd0bd944e2d60e0ce56efae80ba60b7e310714ef58c526da3290"

  url "https://github.com/pmndre/pine/releases/download/v#{version}/Pine-#{version}-#{arch}.dmg"
  name "Pine"
  desc "Event-driven multi-agent daemon and its desktop app"
  homepage "https://pine.pmnd.re/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Pine.app"
  binary "#{appdir}/Pine.app/Contents/Resources/bin/pine"

  zap trash: [
        "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/dev.pine.desktop.sfl*",
        "~/Library/Application Support/Pine",
        "~/Library/Caches/dev.pine.desktop",
        "~/Library/Caches/dev.pine.desktop.ShipIt",
        "~/Library/HTTPStorages/dev.pine.desktop",
        "~/Library/Preferences/dev.pine.desktop.plist",
        "~/Library/Saved Application State/dev.pine.desktop.savedState",
      ],
      rmdir: "~/.pine"
end
