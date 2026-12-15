cask "replaywebpage" do
  version "2.5.8"
  sha256 "41a53abf1e1474e39b372cdd1a10b28c1e1d08967da5fcaf61c3be4fcb62b4b4"

  url "https://github.com/webrecorder/replayweb.page/releases/download/v#{version}/ReplayWeb.page-#{version}.dmg"
  name "ReplayWeb.page"
  desc "Web archive viewer for WARC and WACZ files"
  homepage "https://replayweb.page/"

  depends_on macos: :ventura

  app "ReplayWeb.page.app"

  zap trash: [
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/net.webrecorder.replaywebpage.sfl*",
    "~/Library/Application Support/ReplayWeb.page",
    "~/Library/Logs/ReplayWeb.page",
    "~/Library/Preferences/net.webrecorder.replaywebpage.plist",
    "~/Library/Saved Application State/net.webrecorder.replaywebpage.savedState",
  ]
end
