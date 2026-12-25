cask "archivewebpage" do
  url_end = on_system_conditional macos: "dmg", linux: "AppImage"

  version "0.17.5"
  sha256 arm:          "6ec239570ccf21be9e02ccb6a1891326dac91c3c4d7b5346841203be1496d52b",
         intel:        "6ec239570ccf21be9e02ccb6a1891326dac91c3c4d7b5346841203be1496d52b",
         x86_64_linux: "1ccf23b5447f8af3c453470044fb186a1a703c15206c5d0c09706123dc2429c4"

  on_macos do
    depends_on macos: :ventura

    app "ArchiveWeb.page.app"

    zap trash: [
      "~/Library/Application Support/ArchiveWeb.page",
      "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/net.webrecorder.archivewebpage.sfl*",
      "~/Library/Caches/net.webrecorder.archivewebpage",
      "~/Library/Caches/net.webrecorder.archivewebpage.ShipIt",
      "~/Library/HTTPStorages/net.webrecorder.archivewebpage",
      "~/Library/Logs/ArchiveWeb.page",
      "~/Library/Preferences/net.webrecorder.archivewebpage.plist",
      "~/Library/Saved Application State/net.webrecorder.archivewebpage.savedState",
    ]
  end
  on_linux do
    depends_on arch: :x86_64

    app_image "ArchiveWeb.page-#{version}.AppImage", target: "ArchiveWeb.page.AppImage"

    zap trash: [
      "~/.cache/@webrecorderarchivewebpage-updater",
      "~/.config/ArchiveWeb.page",
      "~/.config/archivewebpage",
    ]
  end

  url "https://github.com/webrecorder/archiveweb.page/releases/download/v#{version}/ArchiveWeb.page-#{version}.#{url_end}"
  name "ArchiveWeb.page"
  desc "Archive webpages manually to WARC or WACZ files as you browse the web"
  homepage "https://archiveweb.page/"
end
