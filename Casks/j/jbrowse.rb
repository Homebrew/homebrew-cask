cask "jbrowse" do
  version "4.3.1"
  sha256 "602e748bf3cf8ecf40448e078183e7d8aa356888318d34d3d9fb6c6bc73b5a35"

  url "https://github.com/GMOD/jbrowse-components/releases/download/v#{version}/jbrowse-desktop-v#{version}-mac.dmg"
  name "JBrowse"
  desc "Genome browser"
  homepage "https://jbrowse.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "JBrowse 2.app"

  zap trash: [
    "~/Library/Application Support/@jbrowse",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/org.jbrowse*.app.sfl*",
    "~/Library/Application Support/JBrowse 2",
    "~/Library/Preferences/org.jbrowse*.app.plist",
  ]
end
