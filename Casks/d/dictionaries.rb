cask "dictionaries" do
  version "3.1"
  sha256 "194a5eb8347f8c19f427c9d3212a75fae7d81db4eb238ffea34b60e3f9a0d57b"

  url "https://download.dictionaries.io/mac/Dictionaries-#{version}.zip"
  name "Dictionaries"
  desc "Translate words without ever opening a dictionary"
  homepage "https://dictionaries.io/"

  livecheck do
    url "https://dictionaries.io/updates/mac/v2/appcast"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on :macos

  app "Dictionaries.app"

  zap trash: [
    "~/Library/Application Scripts/io.dictionaries.Dictionaries.Helper",
    "~/Library/Application Support/io.dictionaries.Dictionaries",
    "~/Library/Caches/io.dictionaries.Dictionaries*",
    "~/Library/Containers/io.dictionaries.Dictionaries",
    "~/Library/HTTPStorages/io.dictionaries.Dictionaries",
    "~/Library/Preferences/io.dictionaries.Dictionaries.plist",
  ]
end
