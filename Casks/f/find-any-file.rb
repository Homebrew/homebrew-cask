cask "find-any-file" do
  version "2.7,442.2"
  sha256 :no_check # required as upstream package is updated in-place

  url "https://s3.amazonaws.com/files.tempel.org/FindAnyFile_#{version.csv.first}.zip"
  name "Find Any File"
  desc "File finder"
  homepage "https://findanyfile.app/"

  livecheck do
    url "https://findanyfile.app/appcast#{version.major}.php"
    strategy :sparkle
  end

  auto_updates true
  depends_on :macos

  app "Find Any File.app"

  zap trash: [
    "~/Library/Application Support/Find Any File",
    "~/Library/HTTPStorages/org.tempel.findanyfile",
    "~/Library/Preferences/org.tempel.findanyfile.plist",
  ]
end
