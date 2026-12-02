cask "glyphs" do
  version "4.2,4207"
  sha256 "c60f5b0b7f1f55ba391075643dd2db9c787238b9b809b491fb33604a2b48456f"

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
