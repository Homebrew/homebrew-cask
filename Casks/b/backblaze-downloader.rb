cask "backblaze-downloader" do
  version "10.0.4.1082"
  sha256 :no_check

  url "https://secure.backblaze.com/mac_restore_downloader"
  name "Backblaze Downloader"
  desc "Download Backblaze restored files more reliably"
  homepage "https://www.backblaze.com/"

  livecheck do
    url :url
    strategy :extract_plist do |items|
      items["com.backblaze.BackblazeDownloader"]&.short_version
    end
  end

  depends_on :macos

  app "BackblazeDownloader.app"

  uninstall quit: "com.backblaze.BackblazeDownloader"

  zap trash: [
    "~/Library/Logs/BackblazeDownloader",
    "~/Library/Preferences/com.backblaze.BackblazeDownloader.plist",
    "~/Library/Saved Application State/com.backblaze.BackblazeDownloader.savedState",
  ]
end
