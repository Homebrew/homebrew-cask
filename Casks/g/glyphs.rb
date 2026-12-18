cask "glyphs" do
  version "4.2,4209"
  sha256 "c01072b533dc0ab173c298edf030f7fdf673c244fe25d74c31223ed5fd14e4c3"

  url "https://updates.glyphsapp.com/Glyphs#{version.csv.first}-#{version.csv.second}.zip"
  name "Glyphs"
  desc "Font editor"
  homepage "https://glyphsapp.com/"

  livecheck do
    url "https://updates.glyphsapp.com/appcast#{version.major}.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :monterey

  app "Glyphs #{version.major}.app"

  uninstall quit: "com.GeorgSeifert.Glyphs*"

  zap trash: [
    "~/Library/Application Support/bugsnag-shared-com.GeorgSeifert.Glyphs#{version.major}",
    "~/Library/Application Support/com.apple.sharedfilelist/com.apple.LSSharedFileList.ApplicationRecentDocuments/com.georgseifert.glyphs#{version.major}.sfl*",
    "~/Library/Application Support/com.GeorgSeifert.Glyphs#{version.major}",
    "~/Library/Application Support/Glyphs #{version.major}",
    "~/Library/Application Support/Glyphs",
    "~/Library/Caches/bugsnag-shared-com.GeorgSeifert.Glyphs#{version.major}",
    "~/Library/Caches/com.apple.helpd/SDMHelpData/Other/English/HelpSDMIndexFile/com.GeorgSeifert.Glyphs#{version.major}.help*",
    "~/Library/Caches/com.GeorgSeifert.Glyphs#{version.major}",
    "~/Library/HTTPStorages/com.GeorgSeifert.Glyphs#{version.major}",
    "~/Library/Preferences/com.GeorgSeifert.Glyphs#{version.major}.plist",
  ]
end
