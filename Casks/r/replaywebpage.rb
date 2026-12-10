cask "replaywebpage" do
  version "2.5.7"
  sha256 "24b8928756571c0192889ed45761ed607e02c2e539827f2bebbb249a552acd25"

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
