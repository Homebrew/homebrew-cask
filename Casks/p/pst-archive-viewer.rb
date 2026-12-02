cask "pst-archive-viewer" do
  version "1.1.2"
  sha256 :no_check

  url "https://downloads.pstviewer.app/PST-Archive-Viewer-#{version}.dmg"
  name "PST Archive Viewer"
  desc "Open and search huge Outlook PST archives"
  homepage "https://pstviewer.app/"

  livecheck do
    url "https://pstviewer.app/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :monterey

  app "PST Archive Viewer.app"

  zap trash: [
    "~/Library/Application Support/PST Archive Viewer",
  ]
end
