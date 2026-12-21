cask "slidepilot" do
  version "2.2"
  sha256 "2f3a2641fbdde87f474fdb98ada5e96afddd352b4de2fc01969d305921b28c9c"

  url "https://github.com/SlidePilot/SlidePilot-Universal/releases/download/#{version}/SlidePilot-#{version}-macOS.zip"
  name "SlidePilot"
  desc "PDF presentation tool"
  homepage "https://slidepilotapp.com/"

  depends_on macos: :tahoe

  app "SlidePilot.app"

  zap trash: [
    "~/Library/Application Scripts/de.pascalbraband.SlidePilot.FreeDownload",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/de.pascalbraband.slidepilot.freedownload.sfl*",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/de.pascalbraband.slidepilot.sfl*",
    "~/Library/Caches/de.pascalbraband.SlidePilot",
    "~/Library/Containers/de.pascalbraband.SlidePilot.FreeDownload",
    "~/Library/Preferences/de.pascalbraband.SlidePilot.document-configuration.plist",
    "~/Library/Preferences/de.pascalbraband.SlidePilot.plist",
  ]
end
