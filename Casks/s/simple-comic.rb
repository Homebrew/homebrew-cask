cask "simple-comic" do
  version "1.12.1"
  sha256 "03f84117c77efd6cb2c18dd646e382a8255f86860aa0c53b882eae1db09f99e2"

  url "https://github.com/MaddTheSane/Simple-Comic/releases/download/App-Store-#{version}/Simple.Comic.#{version}.zip"
  name "Simple Comic"
  desc "Comic viewer/reader"
  homepage "https://github.com/MaddTheSane/Simple-Comic"

  depends_on macos: :sequoia

  app "Simple Comic.app"

  zap trash: [
    "~/Library/Application Scripts/com.ToWatchList.SimpleComic",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.towatchlist.simplecomic.sfl*",
    "~/Library/Application Support/Simple Comic",
    "~/Library/Containers/com.ToWatchList.SimpleComic",
  ]
end
